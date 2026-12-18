part of 'suggestion_renderer.dart';

class _SuggestionMiniDiff extends ConsumerStatefulWidget {
  const _SuggestionMiniDiff({
    required this.original,
    required this.suggested,
    required this.originalStartLine,
    this.filePath,
  });
  final String original;
  final String suggested;
  final int originalStartLine;
  final String? filePath;

  @override
  ConsumerState<_SuggestionMiniDiff> createState() =>
      _SuggestionMiniDiffState();
}

class _SuggestionMiniDiffState extends ConsumerState<_SuggestionMiniDiff> {
  /// Languages this block has already asked the registry to fetch. Guards the
  /// warm below from re-entering on every rebuild.
  final Set<String> _warmed = <String>{};

  /// Tokenizing is synchronous and gives up when the grammar is not resident —
  /// which on web means a not-yet-fetched deferred pack. Without this the
  /// block renders plain and STAYS plain, because nothing ever rebuilds it:
  /// the fetch the tokenizer kicks off has no listener. Fetch it here instead
  /// and rebuild once it lands, so a suggestion is highlighted on every
  /// platform rather than only where the grammar happened to be resident.
  void _warmGrammar(String language) {
    if (!_warmed.add(language)) {
      return;
    }
    unawaited(
      ensureLanguageAvailable(language).then((available) {
        if (available && mounted) {
          setState(() {});
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final original = widget.original;
    final suggested = widget.suggested;
    final originalStartLine = widget.originalStartLine;
    final filePath = widget.filePath;
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final codeFont = ref.watch(codeFontFamilyProvider);
    final codeStyle =
        AppFonts.codeStyleDynamic(
          codeFont,
          fontSize: 12,
          height: 1.55,
          color: tokens.textPrimary,
        ).copyWith(
          fontFeatures: AppFonts.codeFontFeatures(
            ligatures: ref.watch(codeFontLigaturesProvider),
          ),
        );
    final originalLines = const LineSplitter().convert(original);
    final suggestedLines = const LineSplitter().convert(suggested);
    final isDark = context.ccTheme?.isDark ?? false;
    final palette = diffSyntaxPalette(isDark: isDark);
    final path = filePath;
    final language = path == null ? null : shikiLangForPath(path);

    // Each side is tokenized as one block (grammar state carries across
    // lines), then indexed per row.
    final originalTokens = highlightDiffLines(
      originalLines.join('\n'),
      language,
      dark: isDark,
    );
    final suggestedTokens = highlightDiffLines(
      suggestedLines.join('\n'),
      language,
      dark: isDark,
    );
    if (language != null &&
        !_anyColored(originalTokens) &&
        !_anyColored(suggestedTokens)) {
      _warmGrammar(language);
    }

    final specs = <DiffLineSpec>[
      const DiffLineSpec(
        kind: DiffLineKind.hunkHeader,
        tokens: <DiffToken>[],
        hunkHeader: '',
      ),
      for (var i = 0; i < originalLines.length; i++)
        DiffLineSpec(
          kind: DiffLineKind.deletion,
          tokens: originalTokens[i],
          oldLine: originalStartLine + i,
        ),
      for (var i = 0; i < suggestedLines.length; i++)
        DiffLineSpec(
          kind: DiffLineKind.addition,
          tokens: suggestedTokens[i],
          newLine: originalStartLine + i,
        ),
    ];
    applyInlineWordDiff(specs, palette);

    final maxLineNumber =
        originalStartLine +
        math.max(originalLines.length, suggestedLines.length);
    final gutterWidth = math.max(
      24.0,
      8.0 * maxLineNumber.toString().length + 12.0,
    );

    return Container(
      decoration: BoxDecoration(
        color: tokens.bgPrimary,
        borderRadius: AppRadii.brMd,
        border: Border.all(color: tokens.borderSecondary),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              color: tokens.bgSecondary.withValues(alpha: 0.6),
              border: Border(
                bottom: BorderSide(color: tokens.borderSecondary, width: 0.5),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                Icon(AppIcons.diff, size: 12, color: tokens.textTertiary),
                const SizedBox(width: 6),
                Text(
                  AppLocalizations.of(context).suggestedChange,
                  style: CcTypography.caption.copyWith(
                    color: tokens.textTertiary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // ONE region over every line, not a `SelectableText` per line: each
          // of those owned its own selection, so a drag down the block only
          // ever highlighted the line it started on. The line-number gutter is
          // excluded below, so the copy is the code and not a column of
          // numbers interleaved with it.
          CcSelectionRegion(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final spec in specs)
                  if (spec.kind != DiffLineKind.hunkHeader)
                    SuggestionDiffLine(
                      spec: spec,
                      style: codeStyle,
                      gutterWidth: gutterWidth,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Whether any token in [lines] carries a syntax color — i.e. the grammar was
/// resident and tokenization actually ran.
bool _anyColored(List<List<DiffToken>> lines) =>
    lines.any((line) => line.any((t) => t.colorValue != null));
