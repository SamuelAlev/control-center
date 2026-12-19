import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_controller.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/voice/voice_waveform.dart';
import 'package:control_center/shared/widgets/window_drag_area.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Design-system dark tokens, read directly: the bar renders in a bare,
/// frameless window with no theme. Like the other floating bars it sits over
/// arbitrary desktop content and commits to the dark surface.
final _t = DesignSystemTokens.dark();

/// The content of the floating dictation window: while listening, a stop
/// button, the time, the voice as a moving strip and the last words heard;
/// afterwards one line saying what became of the text.
class GlobalDictationBar extends ConsumerStatefulWidget {
  /// Creates a [GlobalDictationBar].
  const GlobalDictationBar({super.key});

  @override
  ConsumerState<GlobalDictationBar> createState() => _GlobalDictationBarState();
}

class _GlobalDictationBarState extends ConsumerState<GlobalDictationBar> {
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    // The clock ticks here so a second passing rebuilds this bar only.
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(globalDictationControllerProvider);
    final controller = ref.read(globalDictationControllerProvider.notifier);
    return DefaultTextStyle(
      style: CcFonts.ui(
        textStyle: TextStyle(
          color: _t.fg,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.1,
          decoration: TextDecoration.none,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(color: _t.panel),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(width: 10),
            Expanded(
              child: switch (session.phase) {
                GlobalDictationPhase.listening => _Listening(
                  startedAt: session.startedAt,
                  onStop: controller.finish,
                ),
                GlobalDictationPhase.finalizing => _Message(
                  leading: const CcSpinner(size: 14),
                  text: l10n.dictationFinalizing,
                ),
                GlobalDictationPhase.inserted => _Message(
                  leading: Icon(AppIcons.check, size: 15, color: _t.accent),
                  text: l10n.dictationHudInserted,
                ),
                GlobalDictationPhase.copied => _Message(
                  leading: Icon(AppIcons.copy, size: 15, color: _t.fg),
                  text: l10n.dictationHudCopied,
                ),
                GlobalDictationPhase.nothingHeard => _Message(
                  leading: Icon(AppIcons.micOff, size: 15, color: _t.muted),
                  text: l10n.dictationHudNothingHeard,
                ),
                GlobalDictationPhase.failed => _Message(
                  leading: Icon(AppIcons.micOff, size: 15, color: _t.danger),
                  text: switch (session.error) {
                    DictationErrorKind.micDenied =>
                      l10n.microphonePermissionDenied,
                    DictationErrorKind.startFailed ||
                    DictationErrorKind.none => l10n.dictationFailedToStart,
                  },
                ),
                GlobalDictationPhase.hidden => const SizedBox.shrink(),
              },
            ),
            _BarButton(
              icon: AppIcons.x,
              tooltip: l10n.dictationHudCancel,
              onTap: () => unawaited(controller.cancel()),
            ),
            // Grip handle: the only draggable region, so a press on the stop
            // button can never move the window instead.
            WindowDragArea(
              child: MouseRegion(
                cursor: SystemMouseCursors.grab,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, end: 8),
                  child: Center(
                    child: Icon(
                      AppIcons.gripVertical,
                      size: 14,
                      color: _t.idle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Listening extends ConsumerWidget {
  const _Listening({required this.startedAt, required this.onStop});

  final DateTime? startedAt;
  final Future<void> Function() onStop;

  /// How much of the running text the bar shows: its tail, since the newest
  /// words are the ones being checked.
  static const int _tailChars = 80;

  static String _clock(Duration elapsed) {
    final minutes = elapsed.inMinutes.toString().padLeft(2, '0');
    final seconds = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final levels = ref.read(dictationControllerProvider.notifier).voiceLevels;
    final heard = ref.watch(dictationControllerProvider.select((s) => s.text));
    final started = startedAt;
    final elapsed = started == null
        ? Duration.zero
        : DateTime.now().difference(started);
    final tail = heard.length > _tailChars
        ? '…${heard.substring(heard.length - _tailChars).trimLeft()}'
        : heard;
    return Row(
      children: [
        CcTooltip(
          message: l10n.dictationHudStop,
          child: CcTappable(
            onPressed: () => unawaited(onStop()),
            semanticLabel: l10n.dictationHudStop,
            builder: (context, states) => Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: _t.danger,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: _t.fg,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          _clock(elapsed),
          style: CcFonts.code(
            textStyle: TextStyle(
              fontSize: 12.5,
              color: _t.fg,
              decoration: TextDecoration.none,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 62,
          child: VoiceWaveform(levels: levels, color: _t.fg, height: 22),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: tail.isEmpty
              ? Text(
                  l10n.dictationListening,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: _t.textSecondary),
                )
              // Anchored at its end: the newest words stay in view and the
              // older ones leave by the leading edge.
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Text(
                    tail,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(color: _t.textSecondary),
                  ),
                ),
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.leading, required this.text});

  final Widget leading;
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      children: [
        const SizedBox(width: 2),
        leading,
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
      ],
    ),
  );
}

class _BarButton extends StatelessWidget {
  const _BarButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => CcTooltip(
    message: tooltip,
    child: CcTappable(
      onPressed: onTap,
      semanticLabel: tooltip,
      builder: (context, states) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Icon(icon, size: 16, color: _t.idle),
      ),
    ),
  );
}
