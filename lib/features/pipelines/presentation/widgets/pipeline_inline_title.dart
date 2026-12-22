import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Page-header title that swaps to a field so renaming never needs a dialog.
class PipelineInlineTitle extends StatefulWidget {
  /// Creates a [PipelineInlineTitle].
  const PipelineInlineTitle({
    super.key,
    required this.name,
    required this.subtitle,
    required this.onCommit,
  });

  /// The pipeline's name.
  final String name;

  /// The line under the name.
  final String subtitle;

  /// Called with a changed, non-empty name.
  final ValueChanged<String> onCommit;

  @override
  State<PipelineInlineTitle> createState() => _PipelineInlineTitleState();
}

class _PipelineInlineTitleState extends State<PipelineInlineTitle> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  // Held here so focus can go back to the pencil once the field closes.
  final _pencilFocus = FocusNode(debugLabel: 'rename pencil');
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
    // Handle Escape on the focus node so it cancels *before* blur; a blur
    // listener would otherwise commit the in-progress name.
    _focus.onKeyEvent = (node, event) {
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.escape) {
        _cancel();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    };
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
    _pencilFocus.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focus.hasFocus && _editing) {
      _commit();
    }
  }

  void _start() {
    _controller.text = widget.name;
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    setState(() => _editing = true);
    // The field's autofocus yields to anything focused earlier on the page,
    // which the pencil hands its focus back to as it goes.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _editing) {
        _focus.requestFocus();
      }
    });
  }

  /// Back to the pencil after Enter or Escape. A commit caused by focus
  /// leaving the field leaves focus where the person put it.
  void _returnFocusToPencil() {
    if (!_focus.hasFocus) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_editing) {
        _pencilFocus.requestFocus();
      }
    });
  }

  void _commit() {
    if (!_editing) {
      return;
    }
    _returnFocusToPencil();
    final trimmed = _controller.text.trim();
    setState(() => _editing = false);
    if (trimmed.isEmpty || trimmed == widget.name) {
      return;
    }
    widget.onCommit(trimmed);
  }

  void _cancel() {
    if (!_editing) {
      return;
    }
    _returnFocusToPencil();
    setState(() => _editing = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final titleStyle = CcTypography.display.copyWith(
      fontWeight: FontWeight.w700,
      color: tokens.textPrimary,
      height: 1.25,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_editing)
          CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.escape): _cancel,
            },
            child: CcTextField(
              controller: _controller,
              focusNode: _focus,
              autofocus: true,
              size: CcTextFieldSize.sm,
              textStyle: titleStyle,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _commit(),
            ),
          )
        else
          Row(
            children: [
              Flexible(
                child: Text(
                  widget.name,
                  style: titleStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              CcIconButton(
                icon: AppIcons.pencil,
                tooltip: l10n.rename,
                size: CcButtonSize.sm,
                focusNode: _pencilFocus,
                onPressed: _start,
              ),
            ],
          ),
        const SizedBox(height: 8),
        Text(
          widget.subtitle,
          style: CcTypography.body.copyWith(
            color: tokens.textTertiary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
