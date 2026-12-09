import 'dart:convert';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/features/code_graph/domain/entities/code_symbol.dart';
import 'package:cc_domain/features/code_graph/domain/ports/code_graph_repo_gate.dart';
import 'package:cc_domain/features/code_graph/domain/ports/code_graph_tree_port.dart';
import 'package:cc_domain/features/code_graph/domain/repositories/code_graph_repository.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_harness/tools.dart' show ArgShape, wrongArgumentType;
import 'package:cc_mcp/src/log/cc_mcp_log.dart';

/// Workspace-isolation guard for the repo-scoped code-graph tools. A repo may
/// be linked to several workspaces, so every tool requires the caller's
/// `workspace_id` and we reject access unless [gate] admits [repoId] there:
/// linked to it, with a checkout the server still serves. The underlying
/// repository is itself workspace-partitioned (every query is scoped by
/// `workspaceId`); this check turns a cross-workspace lookup, or one of a
/// repository whose path is refused, into an explicit denial rather than
/// results. Returns an error [CallResult] to short-circuit `run`, or `null`
/// when access is allowed.
Future<CallResult?> _denyUnlessRepoInWorkspace(
  CodeGraphRepoGate gate,
  String workspaceId,
  String repoId,
) async {
  if (!await gate(workspaceId, repoId)) {
    return CallResult.error(
      'Repository $repoId is not part of workspace $workspaceId, or its '
      'checkout is not served.',
    );
  }
  return null;
}

/// [symbols] without those of a repository [gate] does not admit in
/// [workspaceId], so a traversal never lists a refused repository's symbols.
Future<List<CodeSymbol>> _admitted(
  List<CodeSymbol> symbols,
  CodeGraphRepoGate gate,
  String workspaceId,
) async {
  final admitted = <String, bool>{};
  return [
    for (final s in symbols)
      if (admitted[s.repoId] ??= await gate(workspaceId, s.repoId)) s,
  ];
}

/// Graph partition for a call: space worktree when [spaceId] owns one for
/// [repoId], else null (linked checkout). Empty worktree partition is normal
/// (delta-only). Scope is the space, not conversation. Fails open to linked.
Future<String?> _effectiveCheckoutId({
  required CodeGraphTreePort? tree,
  required CodeGraphRepository repository,
  required String workspaceId,
  required String repoId,
  String? spaceId,
}) async {
  if (tree == null) {
    return null;
  }
  String? checkoutId;
  try {
    checkoutId = await tree.checkoutIdFor(
      workspaceId: workspaceId,
      repoId: repoId,
      spaceId: spaceId,
    );
  } on Object catch (e) {
    CcMcpLog.w('code_graph', 'checkout resolution failed for $repoId: $e');
    return null;
  }
  if (checkoutId == null) {
    return null;
  }
  try {
    final built = await repository.hasIndexedFiles(
      workspaceId,
      repoId,
      checkoutId: checkoutId,
    );
    return built ? checkoutId : null;
  } on Object catch (e) {
    CcMcpLog.w('code_graph', 'checkout partition probe failed for $repoId: $e');
    return null;
  }
}

/// Filters [symbols] down to the ones whose file still exists in the tree the CALLER reads
/// and self-heals the graph as it goes.
///
/// The code graph is built from the workspace's linked checkout and is only refreshed by a
/// re-index, so it drifts: it happily returns symbols for files that were renamed or
/// deleted weeks ago.
/// An agent then `read`s those paths, gets "File not found" and retries — the loop this
/// exists to stop.
Future<({List<CodeSymbol> live, int omitted})> _liveSymbols(
  List<CodeSymbol> symbols, {
  required CodeGraphTreePort? tree,
  required CodeGraphRepository repository,
  required String workspaceId,
  String? spaceId,
  String? checkoutId,
}) async {
  if (tree == null || symbols.isEmpty) {
    return (live: symbols, omitted: 0);
  }
  final pathsByRepo = <String, Set<String>>{};
  for (final symbol in symbols) {
    (pathsByRepo[symbol.repoId] ??= <String>{}).add(symbol.filePath);
  }
  final visible = <String, Set<String>>{};
  for (final entry in pathsByRepo.entries) {
    CodeGraphPathAudit? audit;
    try {
      audit = await tree.audit(
        workspaceId: workspaceId,
        repoId: entry.key,
        paths: entry.value.toList(),
        spaceId: spaceId,
        checkoutId: checkoutId,
      );
    } on Object catch (e) {
      CcMcpLog.w('code_graph', 'path audit failed for repo ${entry.key}: $e');
      audit = null;
    }
    if (audit == null) {
      visible[entry.key] = entry.value;
      continue;
    }
    visible[entry.key] = audit.presentForCaller;
    if (audit.goneFromIndexedTree.isNotEmpty) {
      try {
        await repository.deleteFiles(
          workspaceId,
          entry.key,
          audit.goneFromIndexedTree.toList(),
          checkoutId: checkoutId,
        );
        CcMcpLog.i(
          'code_graph',
          'pruned ${audit.goneFromIndexedTree.length} stale file(s) from the '
              'index of repo ${entry.key}',
        );
      } on Object catch (e) {
        CcMcpLog.w('code_graph', 'stale-row prune failed: $e');
      }
    }
  }
  final live = [
    for (final symbol in symbols)
      if (visible[symbol.repoId]?.contains(symbol.filePath) ?? true) symbol,
  ];
  return (live: live, omitted: symbols.length - live.length);
}

/// The `staleOmitted` / `note` fields appended when verification hid symbols, so
/// an empty or thinned result reads as "the index is behind" rather than "this
/// code does not exist".
Map<String, dynamic> _staleNote(int omitted) => omitted == 0
    ? const {}
    : {
        'staleOmitted': omitted,
        'note':
            '$omitted indexed symbol(s) omitted: their files no longer exist '
            'in your working copy, so the code index is stale for them. '
            'Use search_files / search to find the current location.',
      };

Map<String, dynamic> _symbolJson(CodeSymbol s, {int? depth}) => {
  'id': s.id,
  'name': s.name,
  'qualifiedName': s.qualifiedName,
  'kind': s.kind.name,
  'filePath': s.filePath,
  'startLine': s.startLine,
  'endLine': s.endLine,
  if (s.signature.isNotEmpty) 'signature': s.signature,
  'depth': ?depth,
};

/// Ranked symbol search over a repository's indexed code graph (BM25 + vector
/// + RRF, mirroring `search_memory`).
class SearchCodeTool extends McpTool {
  /// Creates a [SearchCodeTool].
  SearchCodeTool({
    required this._repository,
    required this._repoGate,
    this._embeddingService,
    this._tree,
  });

  final CodeGraphRepository _repository;
  final CodeGraphRepoGate _repoGate;
  final EmbeddingPort? _embeddingService;
  final CodeGraphTreePort? _tree;

  @override
  String get name => 'search_code';

  @override
  String get description =>
      'Searches indexed code symbols (functions, classes, methods, fields) in '
      'a repository by name, signature and doc comment. Hybrid BM25 + '
      'semantic by default. Returns ranked symbols with file:line.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace ID the repository belongs to.',
      },
      'repo_id': {
        'type': 'string',
        'description': 'The repository ID to search within.',
      },
      'query': {'type': 'string', 'description': 'Search query.'},
      'mode': {
        'type': 'string',
        'enum': ['keyword', 'semantic', 'hybrid'],
        'description': 'Search mode. Default: hybrid.',
      },
      // Injected from the trusted call scope, never asked of the model: it
      // selects which working copy results are verified against.
      'space_id': {
        'type': 'string',
        'description':
            'Filled in automatically for agent callers; results are verified '
            "against that space's working copy.",
      },
    },
    'required': ['workspace_id', 'repo_id', 'query'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'mode': ArgShape.string,
      'space_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final repoId = arguments['repo_id'];
    final query = arguments['query'];
    final mode = arguments['mode'] as String? ?? 'hybrid';
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (repoId is! String) {
      return CallResult.error('Missing repo_id');
    }
    if (query is! String) {
      return CallResult.error('Missing query');
    }
    final denied = await _denyUnlessRepoInWorkspace(
      _repoGate,
      workspaceId,
      repoId,
    );
    if (denied != null) {
      return denied;
    }

    final spaceId = arguments['space_id'] as String?;
    final checkoutId = await _effectiveCheckoutId(
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      repoId: repoId,
      spaceId: spaceId,
    );

    Float32List? queryEmbedding;
    final embedder = _embeddingService;
    if (mode != 'keyword' && embedder != null && embedder.isReady) {
      try {
        queryEmbedding = await embedder.embed(query);
      } on Object catch (e) {
        // Keyword search still answers; the log says why it was not hybrid.
        CcMcpLog.w(
          'MCP',
          'search_code: query embedding failed, using keyword search: $e',
        );
      }
    }

    final symbols = await _repository.search(
      workspaceId,
      repoId,
      query,
      queryEmbedding: mode == 'keyword' ? null : queryEmbedding,
      checkoutId: checkoutId,
    );
    final verified = await _liveSymbols(
      symbols,
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      checkoutId: checkoutId,
    );
    return CallResult.success(
      jsonEncode({
        'symbols': verified.live.map(_symbolJson).toList(),
        ..._staleNote(verified.omitted),
      }),
    );
  }
}

/// Looks up code symbols by exact name within a repository.
class CodeSymbolTool extends McpTool {
  /// Creates a [CodeSymbolTool].
  CodeSymbolTool({
    required this._repository,
    required this._repoGate,
    this._tree,
  });

  final CodeGraphRepository _repository;
  final CodeGraphRepoGate _repoGate;
  final CodeGraphTreePort? _tree;

  @override
  String get name => 'code_symbol';

  @override
  String get description =>
      'Looks up code symbols by exact name within a repository (e.g. a class '
      'or function name). Returns matches with file:line and signature.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace ID the repository belongs to.',
      },
      'repo_id': {'type': 'string', 'description': 'The repository ID.'},
      'name': {'type': 'string', 'description': 'Exact symbol name.'},
      'space_id': {
        'type': 'string',
        'description':
            'Filled in automatically for agent callers; results are verified '
            "against that space's working copy.",
      },
    },
    'required': ['workspace_id', 'repo_id', 'name'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'space_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final repoId = arguments['repo_id'];
    final symbolName = arguments['name'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (repoId is! String) {
      return CallResult.error('Missing repo_id');
    }
    if (symbolName is! String) {
      return CallResult.error('Missing name');
    }
    final denied = await _denyUnlessRepoInWorkspace(
      _repoGate,
      workspaceId,
      repoId,
    );
    if (denied != null) {
      return denied;
    }
    final spaceId = arguments['space_id'] as String?;
    final checkoutId = await _effectiveCheckoutId(
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      repoId: repoId,
      spaceId: spaceId,
    );
    final symbols = await _repository.getByName(
      workspaceId,
      repoId,
      symbolName,
      checkoutId: checkoutId,
    );
    final verified = await _liveSymbols(
      symbols,
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      checkoutId: checkoutId,
    );
    return CallResult.success(
      jsonEncode({
        'symbols': verified.live.map(_symbolJson).toList(),
        ..._staleNote(verified.omitted),
      }),
    );
  }
}

/// Lists the symbols that call/depend on a given symbol (incoming edges).
class CodeCallersTool extends McpTool {
  /// Creates a [CodeCallersTool].
  CodeCallersTool({
    required this._repository,
    required this._repoGate,
    this._tree,
  });

  final CodeGraphRepository _repository;
  final CodeGraphRepoGate _repoGate;
  final CodeGraphTreePort? _tree;

  @override
  String get name => 'code_callers';

  @override
  String get description =>
      'Lists the symbols that call or depend on a given symbol (incoming '
      'edges). Pass a symbol_id from search_code or code_symbol.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': "The workspace ID the symbol's repository belongs to.",
      },
      'symbol_id': {
        'type': 'string',
        'description': 'The symbol ID (from search_code / code_symbol).',
      },
      'limit': {
        'type': 'integer',
        'description': 'Max results to return (default 50).',
      },
      'space_id': {
        'type': 'string',
        'description':
            'Filled in automatically for agent callers; results are verified '
            "against that space's working copy.",
      },
    },
    'required': ['workspace_id', 'symbol_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'space_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final symbolId = arguments['symbol_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (symbolId is! String) {
      return CallResult.error('Missing symbol_id');
    }
    final denied = await _denyUnlessSymbolInWorkspace(
      _repository,
      _repoGate,
      workspaceId,
      symbolId,
    );
    if (denied != null) {
      return denied;
    }
    final limit = McpTool.clampLimit(arguments, 50);
    final spaceId = arguments['space_id'] as String?;
    // The symbol resolved above carries the repo, which is what the checkout
    // lookup needs; traversal MUST be scoped to it or a worktree's edges into
    // the base partition surface other spaces' callers.
    final checkoutId = await _effectiveCheckoutId(
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      repoId: (await _repository.getById(workspaceId, symbolId))?.repoId ?? '',
      spaceId: spaceId,
    );
    final symbols = await _repository.callers(
      workspaceId,
      symbolId,
      limit: limit,
      checkoutId: checkoutId,
    );
    final verified = await _liveSymbols(
      await _admitted(symbols, _repoGate, workspaceId),
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      checkoutId: checkoutId,
    );
    return CallResult.success(
      jsonEncode({
        'callers': verified.live.map(_symbolJson).toList(),
        ..._staleNote(verified.omitted),
      }),
    );
  }
}

/// Lists the symbols a given symbol calls/depends on (outgoing edges).
class CodeCalleesTool extends McpTool {
  /// Creates a [CodeCalleesTool].
  CodeCalleesTool({
    required this._repository,
    required this._repoGate,
    this._tree,
  });

  final CodeGraphRepository _repository;
  final CodeGraphRepoGate _repoGate;
  final CodeGraphTreePort? _tree;

  @override
  String get name => 'code_callees';

  @override
  String get description =>
      'Lists the symbols a given symbol calls or depends on (outgoing edges). '
      'Pass a symbol_id from search_code or code_symbol.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': "The workspace ID the symbol's repository belongs to.",
      },
      'symbol_id': {
        'type': 'string',
        'description': 'The symbol ID (from search_code / code_symbol).',
      },
      'limit': {
        'type': 'integer',
        'description': 'Max results to return (default 50).',
      },
      'space_id': {
        'type': 'string',
        'description':
            'Filled in automatically for agent callers; results are verified '
            "against that space's working copy.",
      },
    },
    'required': ['workspace_id', 'symbol_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'space_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final symbolId = arguments['symbol_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (symbolId is! String) {
      return CallResult.error('Missing symbol_id');
    }
    final denied = await _denyUnlessSymbolInWorkspace(
      _repository,
      _repoGate,
      workspaceId,
      symbolId,
    );
    if (denied != null) {
      return denied;
    }
    final limit = McpTool.clampLimit(arguments, 50);
    final spaceId = arguments['space_id'] as String?;
    // The symbol resolved above carries the repo, which is what the checkout
    // lookup needs; traversal MUST be scoped to it or a worktree's edges into
    // the base partition surface other spaces' callers.
    final checkoutId = await _effectiveCheckoutId(
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      repoId: (await _repository.getById(workspaceId, symbolId))?.repoId ?? '',
      spaceId: spaceId,
    );
    final symbols = await _repository.callees(
      workspaceId,
      symbolId,
      limit: limit,
      checkoutId: checkoutId,
    );
    final verified = await _liveSymbols(
      await _admitted(symbols, _repoGate, workspaceId),
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      checkoutId: checkoutId,
    );
    return CallResult.success(
      jsonEncode({
        'callees': verified.live.map(_symbolJson).toList(),
        ..._staleNote(verified.omitted),
      }),
    );
  }
}

/// Computes the transitive impact radius (reverse dependencies) of a symbol.
class CodeImpactTool extends McpTool {
  /// Creates a [CodeImpactTool].
  CodeImpactTool({
    required this._repository,
    required this._repoGate,
    this._tree,
  });

  final CodeGraphRepository _repository;
  final CodeGraphRepoGate _repoGate;
  final CodeGraphTreePort? _tree;

  @override
  String get name => 'code_impact';

  @override
  String get description =>
      'Computes the transitive impact radius of a symbol — everything that '
      'directly or indirectly depends on it, up to a depth. Use before editing '
      'to gauge blast radius.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description': "The workspace ID the symbol's repository belongs to.",
      },
      'symbol_id': {'type': 'string', 'description': 'The symbol ID.'},
      'depth': {
        'type': 'integer',
        'description': 'Max hops to traverse (1-6, default 2).',
      },
      'space_id': {
        'type': 'string',
        'description':
            'Filled in automatically for agent callers; results are verified '
            "against that space's working copy.",
      },
    },
    'required': ['workspace_id', 'symbol_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'space_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final workspaceId = arguments['workspace_id'];
    final symbolId = arguments['symbol_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    if (symbolId is! String) {
      return CallResult.error('Missing symbol_id');
    }
    final denied = await _denyUnlessSymbolInWorkspace(
      _repository,
      _repoGate,
      workspaceId,
      symbolId,
    );
    if (denied != null) {
      return denied;
    }
    final depthArg = arguments['depth'];
    final depth = depthArg is int ? depthArg : 2;
    final spaceId = arguments['space_id'] as String?;
    final checkoutId = await _effectiveCheckoutId(
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      repoId: (await _repository.getById(workspaceId, symbolId))?.repoId ?? '',
      spaceId: spaceId,
    );
    final subgraph = await _repository.impactRadius(
      workspaceId,
      symbolId,
      depth: depth,
      checkoutId: checkoutId,
    );
    final root = subgraph.root;
    // The root is reported as-is (the caller named its symbol_id and the guard
    // above resolved it); only the impact set is verified, since that is what
    // the agent goes on to open.
    final verified = await _liveSymbols(
      await _admitted(subgraph.nodes, _repoGate, workspaceId),
      tree: _tree,
      repository: _repository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      checkoutId: checkoutId,
    );
    return CallResult.success(
      jsonEncode({
        'root': root == null ? null : _symbolJson(root, depth: 0),
        'impacted': verified.live
            .map((s) => _symbolJson(s, depth: subgraph.depthById[s.id]))
            .toList(),
        'edgeCount': subgraph.edges.length,
        ..._staleNote(verified.omitted),
      }),
    );
  }
}

/// Workspace-isolation guard for the symbol-scoped tools (callers/callees/
/// impact), which take a `symbol_id` rather than a `repo_id`. The repository's
/// `getById` is itself workspace-partitioned, so a symbol from another
/// workspace resolves to `null` — surfaced here as an explicit denial rather
/// than empty graph results, as is a symbol of a repository [gate] does not
/// admit. Returns an error [CallResult] to short-circuit `run`, or `null` when
/// the symbol exists in [workspaceId] and may be read.
Future<CallResult?> _denyUnlessSymbolInWorkspace(
  CodeGraphRepository repository,
  CodeGraphRepoGate gate,
  String workspaceId,
  String symbolId,
) async {
  final symbol = await repository.getById(workspaceId, symbolId);
  if (symbol == null || !await gate(workspaceId, symbol.repoId)) {
    return CallResult.error(
      'Symbol $symbolId not found in workspace $workspaceId.',
    );
  }
  return null;
}
