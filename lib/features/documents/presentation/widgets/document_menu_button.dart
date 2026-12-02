import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The ghost `…` button that opens a documents overflow menu.
///
/// The button drives the menu through a controller: a button handed to the
/// menu as a plain target wins the tap and the menu never opens, and one left
/// without a handler renders disabled.
class DocumentMenuButton extends StatefulWidget {
  /// Creates a [DocumentMenuButton].
  const DocumentMenuButton({super.key, required this.items});

  /// Rows of the menu.
  final List<CcMenuItem> items;

  @override
  State<DocumentMenuButton> createState() => _DocumentMenuButtonState();
}

class _DocumentMenuButtonState extends State<DocumentMenuButton> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CcMenu(
    controller: _controller,
    toggleOnTargetTap: false,
    targetAnchor: AlignmentDirectional.bottomEnd,
    followerAnchor: AlignmentDirectional.topEnd,
    items: widget.items,
    target: CcIconButton(
      icon: AppIcons.moreHorizontal,
      size: CcButtonSize.sm,
      tooltip: AppLocalizations.of(context).moreLabel,
      onPressed: _controller.toggle,
    ),
  );
}
