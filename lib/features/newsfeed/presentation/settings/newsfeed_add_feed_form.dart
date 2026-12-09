import 'package:cc_domain/features/newsfeed/domain/entities/rss_feed.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What the add-feed dialog hands back on submit.
class NewsfeedAddFeedResult {
  /// Creates a [NewsfeedAddFeedResult].
  const NewsfeedAddFeedResult({
    required this.name,
    required this.url,
    required this.userAgent,
  });

  /// The feed's display name.
  final String name;

  /// The feed URL.
  final String url;

  /// The User-Agent to fetch with; empty uses the app's own.
  final String userAgent;
}

/// The add-feed dialog's body: name and URL, then the User-Agent under
/// Advanced (empty is the default, so the header can badge a set one).
class NewsfeedAddFeedForm extends StatefulWidget {
  /// Creates a [NewsfeedAddFeedForm].
  const NewsfeedAddFeedForm({
    super.key,
    required this.existingFeeds,
    required this.onSubmit,
    required this.onCancel,
  });

  /// The feeds already registered, to refuse a duplicate URL.
  final List<RssFeed> existingFeeds;

  /// Fired with the entered feed once it passes the checks.
  final void Function(NewsfeedAddFeedResult result) onSubmit;

  /// Closes the dialog without adding anything.
  final VoidCallback onCancel;

  @override
  State<NewsfeedAddFeedForm> createState() => _NewsfeedAddFeedFormState();
}

class _NewsfeedAddFeedFormState extends State<NewsfeedAddFeedForm> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _urlCtrl = TextEditingController();
  final TextEditingController _uaCtrl = TextEditingController();
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // The Advanced badge follows the User-Agent as it is typed.
    _uaCtrl.addListener(_onUserAgentChanged);
  }

  void _onUserAgentChanged() => setState(() {});

  @override
  void dispose() {
    _nameCtrl.dispose();
    _urlCtrl.dispose();
    _uaCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    final name = _nameCtrl.text.trim();
    final url = _urlCtrl.text.trim();

    if (name.isEmpty || url.isEmpty) {
      setState(() => _error = l10n.nameAndUrlRequired);
      return;
    }

    final normalizedUrl = url.toLowerCase();
    if (widget.existingFeeds.any((f) => f.url.toLowerCase() == normalizedUrl)) {
      CcToastScope.of(context).show(l10n.feedAlreadyExists);
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });
    widget.onSubmit(
      NewsfeedAddFeedResult(
        name: name,
        url: url,
        userAgent: _uaCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.sm),
        SettingsField(
          label: l10n.nameLabel,
          layout: SettingsFieldLayout.stacked,
          child: CcTextField(
            autofocus: true,
            hintText: l10n.egTheVerge,
            controller: _nameCtrl,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsField(
          label: l10n.feedUrlLabel,
          layout: SettingsFieldLayout.stacked,
          child: CcTextField(
            hintText: l10n.feedUrlExample,
            controller: _urlCtrl,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsAdvanced(
          changed: _uaCtrl.text.trim().isEmpty ? 0 : 1,
          children: [
            SettingsField(
              label: l10n.userAgent,
              hint: l10n.userAgentDescription,
              layout: SettingsFieldLayout.stacked,
              child: CcTextField(
                hintText: l10n.mozillaUserAgent,
                controller: _uaCtrl,
              ),
            ),
          ],
        ),
        if (_error case final error?) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            error,
            style: CcTypography.bodySm.copyWith(color: tokens.textErrorPrimary),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CcButton(
              onPressed: _submitting ? null : widget.onCancel,
              variant: CcButtonVariant.ghost,
              child: Text(l10n.cancel),
            ),
            const SizedBox(width: AppSpacing.md),
            CcButton(
              onPressed: _submitting ? null : _submit,
              child: Text(_submitting ? l10n.addingEllipsis : l10n.addFeed),
            ),
          ],
        ),
      ],
    );
  }
}
