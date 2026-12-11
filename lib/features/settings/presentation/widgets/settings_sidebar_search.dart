import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/keybindings/keybinding_dispatcher.dart';
import 'package:control_center/core/keybindings/keybinding_providers.dart';
import 'package:control_center/features/settings/providers/settings_search_providers.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The settings sidebar's search field, wired to the shared search state
/// (`settingsSidebarSearchProvider`). Sits above the scrolling page list, so
/// it stays in place however far the list is scrolled; `/` from anywhere in
/// settings puts the caret in it.
class SettingsSidebarSearch extends ConsumerStatefulWidget {
  /// Creates a [SettingsSidebarSearch].
  const SettingsSidebarSearch({super.key});

  @override
  ConsumerState<SettingsSidebarSearch> createState() =>
      _SettingsSidebarSearchState();
}

class _SettingsSidebarSearchState extends ConsumerState<SettingsSidebarSearch> {
  KeybindingScopeHandle? _shortcut;

  @override
  void initState() {
    super.initState();
    _shortcut = ref.read(keybindingDispatcherProvider).registerScope({
      'settings.search': () =>
          ref.read(settingsSidebarSearchProvider).focusNode.requestFocus(),
    });
  }

  @override
  void dispose() {
    _shortcut?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final search = ref.watch(settingsSidebarSearchProvider);
    // The rail has no room for a field; the pages stay one click away there.
    if (CcSidebarScope.collapsedOf(context) ?? false) {
      return const SizedBox.shrink();
    }
    return SettingsSidebarSearchField(
      controller: search.query,
      focusNode: search.focusNode,
      onSubmitted: search.submit,
      onClear: search.clear,
    );
  }
}

/// The search field at the top of the settings sidebar.
///
/// The slash key hint shows only while the field is empty and unfocused:
/// that is the one moment the shortcut is what the reader needs to know.
class SettingsSidebarSearchField extends StatelessWidget {
  /// Creates a [SettingsSidebarSearchField].
  const SettingsSidebarSearchField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
    required this.onClear,
  });

  /// The query.
  final TextEditingController controller;

  /// The field's focus, which also carries the arrow, Enter and Escape keys.
  final FocusNode focusNode;

  /// Opens the highlighted result.
  final VoidCallback onSubmitted;

  /// Empties the query.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return LayoutBuilder(
      builder: (context, constraints) {
        // While the sidebar slides to or from its rail there is a moment with
        // no room for a field: hold its height so the pages below do not jump.
        if (constraints.maxWidth < _minWidth) {
          return const SizedBox(height: _railHeight);
        }
        return _field(context, l10n, tokens);
      },
    );
  }

  static const double _minWidth = 120;

  /// The top inset plus a small text field.
  static const double _railHeight = AppSpacing.sm + 32;

  Widget _field(
    BuildContext context,
    AppLocalizations l10n,
    DesignSystemTokens tokens,
  ) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(10, AppSpacing.sm, 10, 0),
      child: ListenableBuilder(
        listenable: Listenable.merge([controller, focusNode]),
        builder: (context, _) => CcTextField(
          controller: controller,
          focusNode: focusNode,
          size: CcTextFieldSize.sm,
          hintText: l10n.settingsSearchHint,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => onSubmitted(),
          prefix: Icon(AppIcons.search, size: 14, color: tokens.fgTertiary),
          suffix: controller.text.isNotEmpty
              ? CcIconButton(
                  icon: AppIcons.x,
                  size: CcButtonSize.sm,
                  tooltip: l10n.settingsSearchClear,
                  semanticLabel: l10n.settingsSearchClear,
                  onPressed: onClear,
                )
              : focusNode.hasFocus
              ? null
              : const ExcludeSemantics(child: CcKbd(keyLabel: '/')),
        ),
      ),
    );
  }
}

/// What the settings search found, in place of the page list.
class SettingsSidebarSearchResults extends StatelessWidget {
  /// Creates a [SettingsSidebarSearchResults].
  const SettingsSidebarSearchResults({
    super.key,
    required this.query,
    required this.results,
    required this.highlighted,
    required this.onOpen,
  });

  /// The query, for the nothing-found line.
  final String query;

  /// The results, best first.
  final List<SettingsSearchResult> results;

  /// The index Enter opens.
  final int highlighted;

  /// Opens a result.
  final ValueChanged<SettingsSearchResult> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    if (results.isEmpty) {
      return Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          20,
          AppSpacing.md,
          20,
          AppSpacing.md,
        ),
        child: Semantics(
          liveRegion: true,
          child: Text(
            l10n.settingsSearchNoResults(query.trim()),
            style: CcTypography.caption.copyWith(
              color: tokens.textSecondary,
              height: 1.45,
            ),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < results.length; i++)
            _ResultRow(
              result: results[i],
              highlighted: i == highlighted,
              onPressed: () => onOpen(results[i]),
            ),
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({
    required this.result,
    required this.highlighted,
    required this.onPressed,
  });

  final SettingsSearchResult result;
  final bool highlighted;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final page = result.item.label(l10n);
    final scope = result.group.label(l10n);
    // A row inside a page leads with the row and names the page under it; a
    // page leads with its own name and names its scope.
    final title = result.match ?? page;
    final where = result.match == null ? scope : '$scope · $page';
    return CcTappable(
      onPressed: onPressed,
      // The field keeps the focus; arrows move the highlight.
      canRequestFocus: false,
      semanticLabel: '$title, $where',
      semanticSelected: highlighted,
      builder: (context, states) => ColoredBox(
        color: highlighted || states.contains(WidgetState.hovered)
            ? tokens.bgPrimaryHover
            : const Color(0x00000000),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 12, 6),
          child: Row(
            children: [
              Icon(result.item.icon, size: 16, color: tokens.fgTertiary),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.bodySm.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      where,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CcTypography.caption.copyWith(
                        color: tokens.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
