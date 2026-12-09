import 'package:cc_markdown/cc_markdown.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders markdown at phone body scale, themed from the design-system tokens.
///
/// PR descriptions, review bodies and conversation comments are markdown. On a
/// phone the fixed cost of that is small — the headings shrink to something a
/// narrow column can hold and code blocks scroll sideways instead of forcing
/// the page to — but the alternative is showing `## Summary` and `- [ ]` as
/// literal text, which is what "plain text is fine on mobile" actually means
/// in practice.
///
/// There is deliberately no syntax highlighting: the highlighter is a grammar
/// registry the desktop ships and the phone should not download to colour a
/// four-line snippet inside a PR body.
class PhoneMarkdown extends StatelessWidget {
  /// Creates a [PhoneMarkdown] rendering [data].
  const PhoneMarkdown({
    super.key,
    required this.data,
    this.fontSize = 14,
    this.onTaskCheckboxChanged,
  }) : streaming = false;

  /// Renders [data] while it is still growing (a live agent answer): each
  /// delta re-parses only the open tail instead of the whole document, and
  /// no intermediate text enters the shared parse cache. Rebuild with the
  /// default constructor once the text is final.
  const PhoneMarkdown.streaming({super.key, required this.data})
    : fontSize = 14,
      onTaskCheckboxChanged = null,
      streaming = true;

  /// The markdown source.
  final String data;

  /// Whether [data] is a live, still-growing stream.
  final bool streaming;

  /// Base body size; headings scale off it.
  final double fontSize;

  /// Task-list checkbox toggle. Null keeps the boxes read-only.
  final void Function(int index, bool checked)? onTaskCheckboxChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    if (data.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final style = phoneMarkdownStyle(t, fontSize);
    if (streaming) {
      return CcStreamingMarkdown.value(
        data: data,
        style: style,
        imageBuilder: _phoneMarkdownImage,
      );
    }
    return CcMarkdown(
      data: data,
      style: style,
      onTaskCheckboxChanged: onTaskCheckboxChanged,
      imageBuilder: _phoneMarkdownImage,
    );
  }
}

/// One stable builder, so the markdown block memo survives rebuilds; the
/// image resolves the media endpoint itself.
Widget _phoneMarkdownImage(String url, String? alt, String? title) =>
    _PhoneMarkdownImage(url: url, alt: alt);

/// Approval commands reuse phone markdown's code-block styling, but render
/// verbatim source: a script may contain fence delimiters or trailing newlines.
/// Copy bypasses selection filters so every source byte stays intact.
class PhoneApprovalCodeBlock extends StatelessWidget {
  const PhoneApprovalCodeBlock({
    super.key,
    required this.source,
    this.language = 'bash',
  });

  final String source;

  /// Code-fence language identifier; technical names are not translated.
  final String language;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final style = phoneMarkdownStyle(t, 13);
    return Container(
      width: double.infinity,
      decoration: style.codeblockDecoration,
      padding: style.codeblockPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                language,
                style: style.code?.copyWith(color: t.textTertiary),
              ),
              const Spacer(),
              CcButton(
                variant: CcButtonVariant.ghost,
                onPressed: () => Clipboard.setData(ClipboardData(text: source)),
                child: Text(AppLocalizations.of(context).copyCommand),
              ),
            ],
          ),
          // RTL carve-out: shell source keeps its own LTR direction, independent
          // of the language of the approval card and Copy control around it.
          Directionality(
            textDirection: TextDirection.ltr,
            child: CcScrollbar(
              thumbVisibility: true,
              scrollbarOrientation: ScrollbarOrientation.bottom,
              child: SingleChildScrollView(
                primary: true,
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(source, style: style.code, softWrap: false),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The phone rendition of an embedded image: proxied through the server, capped
/// to the column, and tappable into the same fullscreen viewer the desktop
/// uses.
///
/// A screenshot in a PR body is the case that makes this worth having at all —
/// at phone-column width it is unreadable, and the phone has no second window
/// to open it in.
class _PhoneMarkdownImage extends ConsumerWidget {
  const _PhoneMarkdownImage({required this.url, required this.alt});

  final String url;
  final String? alt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final labels = CcImageViewerLabels(
      expand: l10n.expand,
      zoomIn: l10n.zoomIn,
      zoomOut: l10n.zoomOut,
      resetZoom: l10n.resetZoom,
      close: l10n.close,
    );
    final endpoint = ref.watch(mediaEndpointProvider).value;
    // A broker-relayed session has no HTTP origin, so there is no proxy to
    // fetch through and the phone must not dial the upstream itself. The alt
    // text is the honest degradation — the same one the avatars take.
    if (endpoint == null || !url.startsWith('http')) {
      return Text(
        alt?.isNotEmpty == true ? alt! : url,
        style: CcTypography.caption.copyWith(color: t.textTertiary),
      );
    }
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final width = MediaQuery.sizeOf(context).width;
    Widget image({required int maxWidth, required BoxFit fit}) => Image.network(
      endpoint.resolve(url, maxWidth: maxWidth),
      fit: fit,
      errorBuilder: (context, error, stack) => Text(
        alt?.isNotEmpty == true ? alt! : url,
        style: CcTypography.caption.copyWith(color: t.textTertiary),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: CcExpandableImage(
        labels: labels,
        title: alt?.isNotEmpty == true ? alt : null,
        borderRadius: BorderRadius.circular(6),
        // The viewer asks for a desktop-class raster: the whole point of
        // expanding is to read detail the column-width fetch threw away.
        viewerBuilder: (_) => image(maxWidth: 2048, fit: BoxFit.contain),
        child: image(maxWidth: (width * dpr).round(), fit: BoxFit.contain),
      ),
    );
  }
}

/// The phone's markdown stylesheet.
CcMarkdownStyle phoneMarkdownStyle(DesignSystemTokens t, [double base = 14]) {
  // Resolved through CcFonts, never a raw family string: the bundled families
  // are package-scoped (`packages/cc_ui/Manrope`) and a literal name silently
  // falls back to the engine default.
  final body = CcFonts.ui(
    textStyle: TextStyle(fontSize: base, height: 1.5, color: t.textSecondary),
  );
  TextStyle heading(double size) => CcFonts.ui(
    textStyle: TextStyle(
      fontSize: size,
      height: 1.3,
      fontWeight: FontWeight.w600,
      color: t.textPrimary,
    ),
  );
  final mono = CcFonts.code(
    textStyle: TextStyle(
      fontSize: base - 1,
      height: 1.45,
      color: t.textPrimary,
    ),
  );
  return CcMarkdownStyle(
    paragraph: body,
    h1: heading(base + 5),
    h2: heading(base + 3),
    h3: heading(base + 1),
    h4: heading(base),
    h5: heading(base),
    h6: heading(base),
    code: mono,
    inlineCode: mono.copyWith(fontSize: base - 1.5),
    link: body.copyWith(color: t.accent),
    blockquote: body.copyWith(color: t.textTertiary),
    bold: TextStyle(fontWeight: FontWeight.w600, color: t.textPrimary),
    italic: const TextStyle(fontStyle: FontStyle.italic),
    listBullet: body,
    tableHead: body.copyWith(fontWeight: FontWeight.w600, color: t.textPrimary),
    tableBody: body,
    blockquoteDecoration: BoxDecoration(
      border: BorderDirectional(
        start: BorderSide(color: t.borderSecondary, width: 3),
      ),
    ),
    blockquotePadding: const EdgeInsetsDirectional.only(start: 12),
    codeblockDecoration: BoxDecoration(
      color: t.bgTertiary,
      borderRadius: BorderRadius.circular(6),
    ),
    codeblockPadding: const EdgeInsets.all(10),
    inlineCodePadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    inlineCodeRadius: 3,
    tableBorder: TableBorder.all(color: t.borderSoft),
    tableCellPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    horizontalRuleColor: t.borderSoft,
    checkbox: _phoneMarkdownCheckbox,
    // A phone column is ~44 characters wide. Treating every newline as a hard
    // break is what makes a GitHub PR body wrap the way its author saw it —
    // CommonMark's paragraph-joining reflows their line breaks away.
    softBreakMode: CcSoftBreakMode.newline,
    blockSpacing: 10,
    listIndent: 18,
  );
}

Widget _phoneMarkdownCheckbox(bool checked, {ValueChanged<bool>? onChanged}) {
  // Same 18×22 layout slot as the desktop markdown checkbox so the painted
  // box sits on the first line (14px at height 1.5 ≈ 21px) rather than a
  // 32px tap target pulling it off.
  return SizedBox(
    width: 18,
    height: 21,
    child: OverflowBox(
      minWidth: 32,
      minHeight: 32,
      maxWidth: 32,
      maxHeight: 32,
      alignment: Alignment.center,
      child: CcCheckbox(value: checked, onChanged: onChanged),
    ),
  );
}
