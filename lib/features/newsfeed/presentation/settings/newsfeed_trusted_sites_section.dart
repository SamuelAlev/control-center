import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/newsfeed/providers/site_allowlist_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/providers/settings_platform.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → You → Newsfeed: trusted sites exempt from content blocking.
///
/// Always in view. While content blocking is off, or in the browser where
/// only the desktop app's reader blocks anything, the list is inert under a
/// sentence saying what it needs, and nothing can be added or removed.
class NewsfeedTrustedSitesSection extends ConsumerWidget {
  /// Creates a [NewsfeedTrustedSitesSection].
  const NewsfeedTrustedSitesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final allowedAsync = ref.watch(siteAllowlistProvider);
    final String? reason;
    if (ref.watch(runsInBrowserProvider)) {
      reason = l10n.newsfeedContentBlockingDesktopOnly;
    } else if (!ref.watch(contentBlockingProvider)) {
      reason = l10n.newsfeedTrustedSitesNeedBlocking;
    } else {
      reason = null;
    }

    return SectionCard(
      label: l10n.trustedSitesSectionTitle,
      padding: const EdgeInsets.fromLTRB(0, AppSpacing.md, 0, 8),
      headerPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 0),
      headerAlignment: CrossAxisAlignment.center,
      trailing: CcButton(
        variant: CcButtonVariant.secondary,
        // The header sits outside the inert body, so the button is disabled
        // here rather than by the wrapper.
        onPressed: reason == null
            ? () => _showAddTrustedSiteDialog(context)
            : null,
        icon: AppIcons.plus,
        child: Text(l10n.addTrustedSite),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SettingsUnavailable(
          reason: reason,
          child: allowedAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CcSpinner()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                '$e',
                style: CcTypography.caption.copyWith(color: t.textErrorPrimary),
              ),
            ),
            data: (domains) {
              final sorted = domains.toList()..sort();
              if (sorted.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    l10n.trustedSitesEmpty,
                    style: CcTypography.caption.copyWith(color: t.textTertiary),
                  ),
                );
              }
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sorted.length,
                separatorBuilder: (_, _) => const CcDivider(),
                itemBuilder: (_, i) => _TrustedSiteRow(domain: sorted[i]),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TrustedSiteRow extends ConsumerWidget {
  const _TrustedSiteRow({required this.domain});

  final String domain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final tokens = context.designSystem;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(AppIcons.shieldOff, size: 18, color: t.fgTertiary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              domain,
              style: CcTypography.body.copyWith(
                color: tokens?.textPrimary ?? t.textPrimary,
              ),
            ),
          ),
          CcTooltip(
            message: l10n.removeTrustedSite,
            child: CcIconButton(
              variant: CcButtonVariant.destructive,
              icon: AppIcons.trash2,
              semanticLabel: l10n.remove,
              onPressed: () =>
                  ref.read(siteAllowlistRepositoryProvider).remove(domain),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _showAddTrustedSiteDialog(BuildContext context) =>
    showCcDialog<String?>(
      context: context,
      builder: (_) => const _AddTrustedSiteDialog(),
    );

/// Asks for a domain and adds it to the trusted sites; owns its text field's
/// controller, so it goes with the dialog.
class _AddTrustedSiteDialog extends ConsumerStatefulWidget {
  const _AddTrustedSiteDialog();

  @override
  ConsumerState<_AddTrustedSiteDialog> createState() =>
      _AddTrustedSiteDialogState();
}

class _AddTrustedSiteDialogState extends ConsumerState<_AddTrustedSiteDialog> {
  final _controller = TextEditingController();
  String? _error;

  // Set once a save starts: Enter and then Add before it lands would save
  // twice and pop twice, closing the settings page under the dialog too.
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final raw = _controller.text.trim();
    if (raw.isEmpty) {
      setState(() => _error = l10n.invalidDomain);
      return;
    }
    final repo = ref.read(siteAllowlistRepositoryProvider);
    final normalised = repo.normalizeDomain(raw);
    if (normalised.isEmpty) {
      setState(() => _error = l10n.invalidDomain);
      return;
    }
    // The dialog's own route, taken before the wait: dismissed meanwhile, it
    // is no longer current, and popping would close the page beneath it.
    final route = ModalRoute.of(context);
    _saving = true;
    try {
      await repo.add(normalised);
    } on Object {
      _saving = false;
      rethrow;
    }
    if (mounted && (route?.isCurrent ?? false)) {
      Navigator.pop(context, normalised);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final error = _error;
    return CcDialog(
      title: l10n.addTrustedSite,
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.trustedSitesSectionTitle),
                const SizedBox(height: 6),
                CcTextField(
                  autofocus: true,
                  hintText: l10n.enterDomainHint,
                  controller: _controller,
                  onSubmitted: (_) => _submit(),
                ),
              ],
            ),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(
                error,
                style: TextStyle(
                  color: (context.designSystem ?? DesignSystemTokens.light())
                      .textErrorPrimary,
                  fontSize: 13,
                ),
              ),
            ],
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CcButton(
                  onPressed: () => Navigator.pop(context),
                  variant: CcButtonVariant.ghost,
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: 12),
                CcButton(onPressed: _submit, child: Text(l10n.addTrustedSite)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
