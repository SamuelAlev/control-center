import 'package:cc_domain/cc_domain.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The signed-in user's profile: display name, email and the git author
/// identity stamped on commits made on their behalf.
///
/// The git author pair sits under Advanced: empty means "use the name and
/// email above", which is what nearly everyone wants, so the default is known
/// here and the header badges a set value.
class ProfileSection extends ConsumerWidget {
  /// Creates a [ProfileSection].
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final identityAsync = ref.watch(currentIdentityProvider);

    return SectionCard(
      label: l10n.profileSectionLabel,
      subtitle: Text(l10n.profileOverlayHint),
      child: identityAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Center(child: CcSpinner()),
        ),
        error: (e, _) => Text(
          failureMessage(l10n, e),
          style: CcTypography.bodySm.copyWith(color: t.textErrorPrimary),
        ),
        // Key by workspace + user so switching workspace reseeds the overlay
        // fields, while refreshes of the same overlay keep in-progress edits.
        data: (me) => _ProfileForm(
          key: ValueKey(
            '${ref.watch(activeWorkspaceIdProvider)}:${me.user.id}',
          ),
          user: me.user,
        ),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({super.key, required this.user});

  final UserDto user;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final TextEditingController _displayName = TextEditingController(
    text: widget.user.displayName,
  );
  late final TextEditingController _email = TextEditingController(
    text: widget.user.email ?? '',
  );
  late final TextEditingController _gitAuthorName = TextEditingController(
    text: widget.user.gitAuthorName ?? '',
  );
  late final TextEditingController _gitAuthorEmail = TextEditingController(
    text: widget.user.gitAuthorEmail ?? '',
  );
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // The Advanced badge counts the git author fields as they are typed.
    _gitAuthorName.addListener(_onAdvancedChanged);
    _gitAuthorEmail.addListener(_onAdvancedChanged);
  }

  void _onAdvancedChanged() => setState(() {});

  /// How many git author overrides are set; empty inherits.
  int get _gitAuthorOverrides => [
    _gitAuthorName,
    _gitAuthorEmail,
  ].where((c) => c.text.trim().isNotEmpty).length;

  @override
  void dispose() {
    _displayName.dispose();
    _email.dispose();
    _gitAuthorName.dispose();
    _gitAuthorEmail.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final workspaceId = ref.read(activeWorkspaceIdProvider);
      final repo = ref.read(identityRepositoryProvider);
      if (workspaceId != null) {
        await repo.updateWorkspaceProfile(
          workspaceId: workspaceId,
          displayName: _displayName.text.trim(),
          email: _email.text.trim(),
          gitAuthorName: _gitAuthorName.text.trim(),
          gitAuthorEmail: _gitAuthorEmail.text.trim(),
        );
      } else {
        await repo.updateProfile(
          displayName: _displayName.text.trim(),
          email: _email.text.trim(),
          gitAuthorName: _gitAuthorName.text.trim(),
          gitAuthorEmail: _gitAuthorEmail.text.trim(),
        );
      }
      ref.invalidate(currentIdentityProvider);
      if (!mounted) {
        return;
      }
      setState(() => _busy = false);
      CcToastScope.of(
        context,
      ).show(l10n.profileSaved, variant: CcToastVariant.success);
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _busy = false);
      CcToastScope.of(
        context,
      ).show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CcTextField(
                controller: _displayName,
                label: l10n.displayNameLabel,
                enabled: !_busy,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: CcTextField(
                controller: _email,
                label: l10n.emailLabel,
                enabled: !_busy,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsAdvanced(
          changed: _gitAuthorOverrides,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CcTextField(
                    controller: _gitAuthorName,
                    label: l10n.gitAuthorNameLabel,
                    enabled: !_busy,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: CcTextField(
                    controller: _gitAuthorEmail,
                    label: l10n.gitAuthorEmailLabel,
                    enabled: !_busy,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: CcButton(
            loading: _busy,
            onPressed: _busy ? null : _save,
            child: Text(l10n.save),
          ),
        ),
      ],
    );
  }
}
