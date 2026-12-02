import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The primary `New` button of the Documents hub: it opens a menu offering
/// `New document` and `New canvas`.
///
/// The button drives the menu through a controller: a button handed to the
/// menu as a plain target wins the tap and the menu never opens.
class DocumentCreateButton extends StatefulWidget {
  /// Creates a [DocumentCreateButton].
  const DocumentCreateButton({super.key, required this.onCreate});

  /// Invoked with the kind the user picked.
  final ValueChanged<DocumentKind> onCreate;

  @override
  State<DocumentCreateButton> createState() => _DocumentCreateButtonState();
}

class _DocumentCreateButtonState extends State<DocumentCreateButton> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CcMenu(
      controller: _controller,
      toggleOnTargetTap: false,
      targetAnchor: AlignmentDirectional.bottomEnd,
      followerAnchor: AlignmentDirectional.topEnd,
      items: [
        CcMenuItem(
          label: l10n.documentsNewDocument,
          icon: AppIcons.fileText,
          onSelected: () => widget.onCreate(DocumentKind.text),
        ),
        CcMenuItem(
          label: l10n.documentsNewCanvas,
          icon: AppIcons.workflow,
          onSelected: () => widget.onCreate(DocumentKind.canvas),
        ),
      ],
      target: CcButton(
        size: CcButtonSize.sm,
        variant: CcButtonVariant.primary,
        trailing: const Icon(AppIcons.chevronDown, size: 14),
        onPressed: _controller.toggle,
        child: Text(l10n.newItemAction),
      ),
    );
  }
}
