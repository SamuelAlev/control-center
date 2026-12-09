import 'package:cc_markdown/src/ast/nodes.dart';
import 'package:cc_markdown/src/cache/parse_cache.dart';
import 'package:cc_markdown/src/parser/parse_options.dart';
import 'package:cc_markdown/src/plugins/plugin.dart';
import 'package:cc_markdown/src/render/node_builder.dart';
import 'package:cc_markdown/src/render/render_context.dart';
import 'package:cc_markdown/src/render/renderer.dart';
import 'package:cc_markdown/src/selection/selection_scope.dart';
import 'package:cc_markdown/src/stream/stream_controller.dart';
import 'package:cc_markdown/src/style/style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Streaming markdown: sealed blocks reuse `identical()` widgets; volatile
/// tail re-parses per frame (`cache: false` to [codeBuilder]). Drivers:
/// [CcStreamingMarkdown.new] (own controller), `.value` (rebuild-per-delta),
/// `.listenable` (parent skips rebuilds).
class CcStreamingMarkdown extends StatefulWidget {
  /// Controller-driven streaming rendering.
  const CcStreamingMarkdown({
    required CcMarkdownStreamController this.controller,
    super.key,
    this.style,
    this.builders,
    this.onTapLink,
    this.onTapImage,
    this.imageBuilder,
    this.codeBuilder,
    this.selectable = false,
  }) : data = null,
       source = null,
       complete = false,
       plugins = CcPluginSet.empty,
       options = const CcParseOptions();

  /// Data-driven: pass the (growing) accumulated text each rebuild. Flip
  /// [complete] to true once the text is final (see [complete]).
  const CcStreamingMarkdown.value({
    required String this.data,
    super.key,
    this.plugins = CcPluginSet.empty,
    this.options = const CcParseOptions(),
    this.style,
    this.builders,
    this.onTapLink,
    this.onTapImage,
    this.imageBuilder,
    this.codeBuilder,
    this.selectable = false,
    this.complete = false,
  }) : controller = null,
       source = null;

  /// Listenable-driven: subscribes to [source]; the parent widget never
  /// rebuilds per delta.
  const CcStreamingMarkdown.listenable({
    required ValueListenable<String> this.source,
    super.key,
    this.plugins = CcPluginSet.empty,
    this.options = const CcParseOptions(),
    this.style,
    this.builders,
    this.onTapLink,
    this.onTapImage,
    this.imageBuilder,
    this.codeBuilder,
    this.selectable = false,
  }) : controller = null,
       data = null,
       complete = false;

  /// External controller (controller constructor only).
  final CcMarkdownStreamController? controller;

  /// Accumulated text (value constructor only).
  final String? data;

  /// Text source (listenable constructor only).
  final ValueListenable<String>? source;

  /// Plugins for the internal controller (value/listenable constructors).
  final CcPluginSet plugins;

  /// Parse options for the internal controller (value/listenable).
  final CcParseOptions options;

  /// Stylesheet (value-equal styles do not invalidate the block memo).
  final CcMarkdownStyle? style;

  /// Builder overrides (identity change invalidates the memo).
  final CcBuilderRegistry? builders;

  /// Link tap callback.
  final void Function(String url)? onTapLink;

  /// Image tap callback.
  final void Function(String url, String? alt, String? title)? onTapImage;

  /// Custom image renderer.
  final CcImageBuilder? imageBuilder;

  /// Custom fenced-code renderer (`cache: false` for the volatile tail).
  final CcCodeBuilder? codeBuilder;

  /// Whether rendered text participates in an ancestor selection region.
  final bool selectable;

  /// Value constructor only: [data] is final. The internal controller runs
  /// its authoritative [CcMarkdownStreamController.complete] parse, which
  /// seeds [CcMarkdownCache] (a later `CcMarkdown` of the same text is a hit)
  /// and keeps the sealed blocks it agrees with, so an answer that stops
  /// streaming in place re-renders only its last block.
  final bool complete;

  @override
  State<CcStreamingMarkdown> createState() => _CcStreamingMarkdownState();
}

class _CcStreamingMarkdownState extends State<CcStreamingMarkdown> {
  CcMarkdownStreamController? _ownedController;
  CcMarkdownStreamController get _controller =>
      widget.controller ?? _ownedController!;

  /// Sealed-block widget memo: index → (block identity, rendered widget).
  final Map<int, (CcSealedBlock, Widget)> _memo = {};
  CcMarkdownStyle? _memoStyle;
  CcBuilderRegistry? _memoBuilders;

  /// The rest of the memo key: everything a memoized sealed block captures
  /// through its render context. Held by IDENTITY — a parent that rebuilds
  /// with a new closure must invalidate, even though the closures are equal in
  /// every way a human would care about.
  void Function(String url)? _memoOnTapLink;
  void Function(String url, String? alt, String? title)? _memoOnTapImage;
  CcImageBuilder? _memoImageBuilder;
  CcCodeBuilder? _memoCodeBuilder;
  bool? _memoSelectable;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _createOwnedController();
    }
    _controller.addListener(_onController);
  }

  /// The internal controller behind the value/listenable constructors, seeded
  /// from the current widget.
  void _createOwnedController() {
    final owned = _ownedController = CcMarkdownStreamController(
      plugins: widget.plugins,
      options: widget.options,
    );
    if (widget.data != null) {
      owned.setText(widget.data!);
      if (widget.complete) {
        owned.complete();
      }
    }
    if (widget.source != null) {
      owned.setText(widget.source!.value);
      widget.source!.addListener(_onSource);
    }
  }

  @override
  void didUpdateWidget(covariant CcStreamingMarkdown old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      // Either side may be the internal controller: a parent can switch
      // between a controller and inline data/source across rebuilds.
      (old.controller ?? _ownedController)?.removeListener(_onController);
      if (widget.controller == null) {
        _createOwnedController();
      } else if (old.controller == null) {
        old.source?.removeListener(_onSource);
        _ownedController?.dispose();
        _ownedController = null;
      }
      _controller.addListener(_onController);
      _memo.clear();
      return;
    }
    if (old.source != widget.source && _ownedController != null) {
      old.source?.removeListener(_onSource);
      widget.source?.addListener(_onSource);
      if (widget.source != null) {
        _ownedController!.setText(widget.source!.value);
      }
    }
    final owned = _ownedController;
    if (widget.data != null && owned != null) {
      if (widget.data != old.data) {
        owned.setText(widget.data!);
      }
      if (widget.complete && !owned.isComplete) {
        owned.complete();
      }
    }
  }

  @override
  void dispose() {
    widget.source?.removeListener(_onSource);
    _controller.removeListener(_onController);
    _ownedController?.dispose();
    super.dispose();
  }

  void _onSource() => _ownedController?.setText(widget.source!.value);

  void _onController() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? const CcMarkdownStyle();
    final builders = widget.builders ?? CcBuilderRegistry.empty;

    // Environment change invalidates the memo. Style compares by VALUE (a
    // token-rebuilt-but-equal style is a non-event); everything else by
    // identity.
    //
    // The five callback/builder props matter as much as `style`/`builders`:
    // memoized widgets capture them through `baseContext` below, so a parent
    // that re-passes a NEW `onTapLink` closure kept firing the OLD handler on
    // every sealed block until the stream happened to mutate — a tap going to
    // a stale callback, which reads as "the link does nothing".
    final ancestorOwnsSelection = CcSelectionScope.of(context);
    final selectable = widget.selectable && !ancestorOwnsSelection;
    if (_memoStyle != style ||
        !identical(_memoBuilders, builders) ||
        !identical(_memoOnTapLink, widget.onTapLink) ||
        !identical(_memoOnTapImage, widget.onTapImage) ||
        !identical(_memoImageBuilder, widget.imageBuilder) ||
        !identical(_memoCodeBuilder, widget.codeBuilder) ||
        _memoSelectable != selectable) {
      _memo.clear();
      _memoStyle = style;
      _memoBuilders = builders;
      _memoOnTapLink = widget.onTapLink;
      _memoOnTapImage = widget.onTapImage;
      _memoImageBuilder = widget.imageBuilder;
      _memoCodeBuilder = widget.codeBuilder;
      _memoSelectable = selectable;
    }

    final renderer = CcRenderer(style: style, builders: builders);
    final baseContext = CcRenderContext(
      style: style,
      onTapLink: widget.onTapLink,
      onTapImage: widget.onTapImage,
      imageBuilder: widget.imageBuilder,
      codeBuilder: widget.codeBuilder,
      selectable: selectable,
    );

    final sealed = _controller.sealedBlocks;
    _memo.removeWhere((i, _) => i >= sealed.length);
    final sealedWidgets = <Widget>[];
    for (var i = 0; i < sealed.length; i++) {
      final block = sealed[i];
      final memoed = _memo[i];
      Widget rendered;
      if (memoed != null && identical(memoed.$1, block)) {
        rendered = memoed.$2;
      } else {
        rendered = renderer.render(
          block.nodes,
          context: baseContext.copyWith(
            footnotes: [
              for (final node in block.nodes)
                if (node is CcFootnoteDef) node,
            ],
          ),
        );
        _memo[i] = (block, rendered);
      }
      if (sealedWidgets.isNotEmpty) {
        sealedWidgets.add(SizedBox(height: style.blockSpacing));
      }
      sealedWidgets.add(rendered);
    }

    // The volatile tail: ephemeral parse, cache:false code blocks. Skipped
    // once complete() collapsed everything into one sealed block.
    Widget? tail;
    // Fast path: the tail is exactly ONE unclosed fence — the shape an LLM
    // answer is dominated by, and the shape that makes streaming quadratic.
    // While a fence is open the boundary cannot advance, so `tailText` is the
    // whole fence so far and the generic parse re-scanned all of it on every
    // delta. The node it would have produced is fully determined by the info
    // string and the body, so build it directly and skip the parse.
    final openFence = _controller.openFenceTail;
    if (openFence != null) {
      tail = renderer.render([
        CcCodeBlock(
          code: openFence.code,
          language: openFence.info.isEmpty ? null : openFence.info,
          closed: false,
        ),
      ], context: baseContext.copyWith(codeCache: false));
    } else {
      final tailText = _controller.tailText;
      if (tailText.trim().isNotEmpty) {
        final tailNodes = CcMarkdownCache.parseEphemeral(
          tailText,
          _controller.plugins,
          options: _controller.options,
        );
        tail = renderer.render(
          tailNodes,
          context: baseContext.copyWith(codeCache: false),
        );
      }
    }

    if (sealedWidgets.isEmpty && tail == null) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sealedWidgets.isNotEmpty)
          // One boundary around the whole sealed prefix: it repaints only
          // when a block seals; the tail repaints every delta anyway.
          RepaintBoundary(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: sealedWidgets,
            ),
          ),
        if (tail != null) ...[
          if (sealedWidgets.isNotEmpty)
            SizedBox(
              height: (widget.style ?? const CcMarkdownStyle()).blockSpacing,
            ),
          // The tail also gets a boundary. "It repaints every delta anyway"
          // is true of the tail WIDGET and beside the point: without a layer
          // of its own, that per-delta repaint propagates to the nearest
          // ancestor boundary — the chat viewport, including every static row
          // above. The boundary bounds the blast radius, not the frequency.
          RepaintBoundary(child: tail),
        ],
      ],
    );
  }
}
