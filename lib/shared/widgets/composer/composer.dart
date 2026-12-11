import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cc_domain/core/domain/value_objects/document_reference.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/infrastructure/clipboard/host_clipboard.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/providers/tab_size_provider.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/attachments/open_attachment_preview.dart';
import 'package:control_center/shared/widgets/composer/attachment_upload_controller.dart';
import 'package:control_center/shared/widgets/composer/attachments/attachment_media.dart';
import 'package:control_center/shared/widgets/composer/attachments/attachment_registry.dart';
import 'package:control_center/shared/widgets/composer/attachments/attachment_strip.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:control_center/shared/widgets/composer/composer_draft.dart';
import 'package:control_center/shared/widgets/composer/composer_history.dart';
import 'package:control_center/shared/widgets/composer/composer_line_actions.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:control_center/shared/widgets/composer/composer_toolbar.dart';
import 'package:control_center/shared/widgets/composer/demo_file_picker.dart';
import 'package:control_center/shared/widgets/composer/file_reference.dart';
import 'package:control_center/shared/widgets/composer/long_paste.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_popup.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_source.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_trigger.dart';
import 'package:control_center/shared/widgets/markdown/auto_wrap_selection_formatter.dart';
import 'package:control_center/shared/widgets/markdown/markdown_indentation.dart';
import 'package:control_center/shared/widgets/markdown/paste_link_formatter.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

/// Horizontal inset the composer box keeps from the edges of the column it is
/// placed in.
///
/// Exposed so status lines stacked directly above it (space provisioning, the
/// typing indicator) can start their content on the composer's own left border
/// instead of guessing the inset — they used to hug the pane edge, which read as
/// unrelated to the composer below them.
const double composerHorizontalMargin = 12;

/// Smallest height cap the text area accepts from [Composer.maxInputHeight],
/// so a short pane still shows a few lines before the field scrolls.
const double _minInputCap = 88;

/// The composer box's own outer margin.
///
/// Shared with the drop target so the "drop to attach" ring is drawn on the
/// composer's border rather than in the gutter beside it.
const EdgeInsets _composerMargin = EdgeInsets.symmetric(
  horizontal: composerHorizontalMargin,
  vertical: 8,
);

/// A keyboard-first chat composer with multi-source `@` mentions, file attachments and
/// (scaffolded) voice dictation.
/// Usage: Composer( hint: 'Message #general… (@ to mention, / for commands)', sources: [
/// AgentMentionSource(agents), SpaceMentionSource(spaces), FileMentionSource(search: (q) =>
/// searchWorkspaceFilesOverRpc(q)), ScratchpadMentionSource(scratchpad: pad, workspaceId:
/// id), SlashCommandSource(commands), ], onSubmit: (submission) async { await
/// sendUseCase.execute(content: submission.text, ...); }, )
class Composer extends ConsumerStatefulWidget {
  /// Creates a new [Composer].
  const Composer({
    super.key,
    required this.sources,
    required this.onSubmit,
    this.hint = 'Type a message…',
    this.enableFilePicker = true,
    this.controller,
    this.draft,
    this.maxInputHeight,
    this.minLines = 1,
    this.expanded = false,
    this.onExpandedChanged,
    this.trailing,
    this.leading,
    this.autofocus = false,
    this.isBusy = false,
    this.onStop,
    this.onPlanToggle,
    this.history,
    this.historyKey,
    this.attachedTop = false,
    this.focusNode,
    this.banner,
    this.clearOnSubmit = true,
    this.submitGuard,
    this.onEscape,
    this.attachmentUpload,
    this.attachmentDiscard,
    this.attachmentScope,
  }) : assert(controller == null || draft == null);

  /// Pluggable mention sources, queried in order; results are grouped under
  /// each source's section header.
  final List<MentionSource> sources;

  /// Called when the user submits (Enter on empty popup, or send button).
  final Future<void> Function(ComposerSubmission) onSubmit;

  /// Placeholder for the input.
  final String hint;

  /// When true, shows the attachment picker.
  final bool enableFilePicker;

  /// Optional external text controller. The composer creates its own when
  /// this is null.
  final TextEditingController? controller;

  /// Session-owned text, mentions and attachments. The host owns its lifetime.
  /// Mutually exclusive with [controller]; omit both for a transient composer.
  final ComposerDraft? draft;

  /// Tallest the text area grows before it scrolls, in logical pixels.
  ///
  /// A prompt is often long, so the cap is a share of the space the composer
  /// lives in rather than a line count: hosts pass ~40% of their pane. Null
  /// falls back to 40% of the window, which is right only for a composer that
  /// spans most of it.
  final double? maxInputHeight;

  /// Minimum number of lines for the input field.
  final int minLines;

  /// Whether the composer fills the height its host gives it, for writing a
  /// long prompt. The host owns this (it has to give the composer that height)
  /// and hears requests to change it through [onExpandedChanged].
  ///
  /// Needs a bounded height from the host; without one the composer stays at
  /// its collapsed size.
  final bool expanded;

  /// Asks the host to expand or collapse the composer: the toolbar toggle,
  /// ⌘/Ctrl+Shift+E, Escape while expanded, and a successful send (which
  /// collapses). Null turns the feature off.
  final ValueChanged<bool>? onExpandedChanged;

  /// Optional widgets rendered in the bottom toolbar, left/right of the
  /// built-in actions (useful for model picker, reasoning chip, etc.).
  final Widget? leading;

  /// Optional widget rendered in the bottom toolbar after the built-in actions.
  final Widget? trailing;

  /// When true, the text field requests focus after the first frame.
  final bool autofocus;

  /// When true, an agent is currently working in this conversation. While busy
  /// and the input is empty, the send button becomes a stop button (calls
  /// [onStop]); once the user types, it reverts to send (the host decides
  /// whether to dispatch or queue the message).
  final bool isBusy;

  /// Called when the user presses the stop button (shown only while [isBusy]
  /// is true and the input is empty). When null, no stop affordance is shown.
  final Future<void> Function()? onStop;

  /// When non-null, Shift+Tab invokes this instead of moving focus (PRD 17 §8
  /// — Cursor-style plan-mode entry). Only the messaging space composer opts
  /// in; other composers keep Shift+Tab as focus traversal.
  ///
  /// The callback flips the *conversation mode*; it deliberately does not
  /// touch the draft. An earlier version inserted a literal `/plan ` prefix,
  /// which did nothing at all: the server layers the prompt into
  /// `<context>…</context>\n\n<text>` before slash parsing, so the prefix
  /// never matched. The conversation's mode is the single authority every
  /// enforcement layer (tool surface, guard preset, sandbox, prompt) already
  /// reads.
  final VoidCallback? onPlanToggle;

  /// Previously sent texts, oldest first, offered for terminal-style recall:
  /// ArrowUp walks backwards through them, ArrowDown forwards, and stepping
  /// past the newest restores the draft being composed before the first
  /// ArrowUp. Null (or empty) disables the feature — ArrowUp/ArrowDown keep
  /// their plain caret meaning.
  ///
  /// The list is read live at keypress time, never copied into state, so a
  /// host whose history updates mid-browse (a message landing in the
  /// conversation) is seen without any sync.
  final List<String>? history;

  /// What the entries in [history] belong to (typically the conversation id).
  /// When it changes between builds the browsing position resets, so an index
  /// picked in one conversation can never surface a prompt from another.
  final String? historyKey;

  /// When true, the box drops its top margin so whatever is stacked directly
  /// above it sits ON its top border instead of floating over a gap.
  ///
  /// The steering strip is the one caller: a queued card is the message the
  /// composer is about to send, so the two read as one surface — the card's
  /// box has no bottom border and this box's top border is the hairline
  /// between them. Off by default; a composer with nothing above it keeps its
  /// full margin.
  final bool attachedTop;

  /// Focus node for the field. The composer creates and owns one when this is
  /// null. An external node is not disposed with the composer — the host that
  /// created it disposes it, and it must outlive this widget.
  final FocusNode? focusNode;

  /// Optional strip rendered inside the box, above the field, naming what
  /// sending will do: the edit session, a command being written. It brings
  /// its own gap to the field below.
  final Widget? banner;

  /// When true (the default), a successful [onSubmit] clears the sent draft.
  /// An edit session turns this off: the host restores the parked draft itself.
  final bool clearOnSubmit;

  /// Decides whether a submission may be sent. False keeps the draft as it is
  /// and skips [onSubmit]; the guard tells the person why. Null sends all.
  final bool Function(ComposerSubmission submission)? submitGuard;

  /// Called instead of blurring when Escape is pressed and the mention popup
  /// is closed. History recall still yields to this, so a session that owns
  /// Escape (editing a message) can cancel itself.
  final VoidCallback? onEscape;

  /// Injected by a host that supports eager uploads; absent for shared
  /// composers whose attachments are references rather than client files.
  final UploadComposerAttachment? attachmentUpload;

  /// Releases uploaded files removed from this draft before sending.
  final DiscardComposerAttachment? attachmentDiscard;

  /// Destination identity. Unretained composers discard files when it changes.
  final String? attachmentScope;

  @override
  ConsumerState<Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<Composer> {
  late TextEditingController _controller;
  late FocusNode _focus;
  final OverlayPortalController _popupCtrl = OverlayPortalController();
  final LayerLink _link = LayerLink();
  late List<ComposerAttachment> _attachments;
  // Structured `#` entity mentions (ticket/pr/meeting) captured when the user
  // picks them from the popup, so their payload survives — the regex re-parse
  // on submit can't recover the entity id. Pruned on submit to those whose
  // inserted token still appears in the text.
  late List<({ResolvedMention mention, String token})> _picked;

  MentionQuery? _activeQuery;
  // The popup hears every key before the field does and closes itself on a
  // pick, so by the time the field hears that key "is the popup open" no
  // longer says whose key it was. This does.
  final MentionPopupKeys _popupKeys = MentionPopupKeys();
  // The key that made a pick, while it is still held: its repeats belong to
  // the pick, not to the field.
  LogicalKeyboardKey? _heldPickKey;
  bool _sending = false;
  bool _composerFocused = false;

  /// Escape left focus on the field's wrapper (see [_onFieldKey]). The box
  /// keeps its focused border meanwhile, so the keyboard's position stays
  /// visible until Tab moves on.
  bool _parked = false;
  bool _isEmpty = true;
  bool _isLong = false;
  late final MarkdownIndentKeyHandler _indentKeys = MarkdownIndentKeyHandler(
    onFirstCapture: () {
      if (mounted) {
        announceMarkdownIndentKeys(context);
      }
    },
  );

  late final LongPasteFormatter _longPaste = LongPasteFormatter(
    onLongPaste: _divertLongPaste,
  );
  AttachmentUploadConfiguration? _uploadConfiguration;
  int _localAttachmentId = 0;

  bool get _isSending => widget.draft?.sending ?? _sending;

  int get _nextAttachmentId {
    final draft = widget.draft;
    return draft == null ? ++_localAttachmentId : ++draft.nextAttachmentId;
  }

  /// True when [_focus] was created here and must be disposed here. An
  /// external [Composer.focusNode] belongs to the host.
  bool _ownsFocusNode = true;

  // Terminal-style prompt recall (see [Composer.history]); the browsing
  // state machine lives in [ComposerHistory], fed at keypress time.
  final ComposerHistory _history = ComposerHistory();

  // Stable across builds (a fresh map would notify the field's actions every
  // frame); reads the controller live since a host may swap it.
  late final Map<Type, Action<Intent>> _lineActions =
      composerLogicalLineActions(() => _controller);

  // Voice-dictation pending span (PRD 25 §2). While a session is live, the
  // dictated text occupies a tracked range [_dictationBase, _dictationBase +
  // _dictationLength) that is replaced ATOMICALLY on each partial — never a
  // whole-field re-parse. Null base = no live dictation.
  int? _dictationBase;

  int _dictationLength = 0;

  // True only while force-finalizing on send, so a late partial forwarded by
  // the VoiceButton during the stop/drain can't re-open a committed span.
  bool _dictationFinalizing = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.draft?.controller ??
        widget.controller ??
        ComposerTextController();
    _attachments = widget.draft?.attachments ?? [];
    _picked = widget.draft?.mentions ?? [];
    widget.draft?.addListener(_onDraftStateChanged);
    _bindRefStyling();
    _isEmpty = _controller.text.trim().isEmpty;
    _isLong = _isLongDraft(_controller.text);
    _bindFocusNode(widget.focusNode);
    _configureUploads();
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focus.requestFocus();
        }
      });
    }
    _controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant Composer old) {
    super.didUpdateWidget(old);
    if (!identical(old.controller, widget.controller) ||
        !identical(old.draft, widget.draft)) {
      _controller.removeListener(_onControllerChanged);
      old.draft?.removeListener(_onDraftStateChanged);
      if (old.controller == null && old.draft == null) {
        _controller.dispose();
      }
      _controller =
          widget.draft?.controller ??
          widget.controller ??
          ComposerTextController();
      widget.draft?.addListener(_onDraftStateChanged);
      _bindRefStyling();
      _controller.addListener(_onControllerChanged);
    }
    // A new scope means the indices name different prompts: drop the browsing
    // position rather than clamping it against a list it was never picked
    // from. The recalled text itself stays in the field — the draft is the
    // user's property, wherever it came from.
    if (widget.historyKey != old.historyKey) {
      _history.reset();
    }
    if (!identical(old.focusNode, widget.focusNode)) {
      _unbindFocusNode();
      _bindFocusNode(widget.focusNode);
    }
    if (old.attachmentScope != widget.attachmentScope ||
        !identical(old.draft, widget.draft)) {
      if (old.draft == null) {
        final previous = List<ComposerAttachment>.of(_attachments);
        _discardAllUploads();
        _attachments.clear();
        for (final a in previous) {
          if (a.refName != null &&
              widget.draft == null &&
              identical(old.controller, widget.controller)) {
            _removeToken(fileRefToken(a.refName!));
          }
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) {
            return;
          }
          for (final a in previous) {
            ref.read(attachmentRegistryProvider.notifier).unregister(a.id);
          }
        });
      }
      _attachments = widget.draft?.attachments ?? [];
      _picked = widget.draft?.mentions ?? [];
      _isEmpty = _controller.text.trim().isEmpty;
      _isLong = _isLongDraft(_controller.text);
      _sending = false;
      _resetDictationSpan();
      _activeQuery = null;
      if (_popupCtrl.isShowing) {
        _popupCtrl.hide();
      }
      _configureUploads();
      _bindRefStyling();
    } else {
      // Keep the draft's state while replacing a stale connection. Old-scope
      // controllers retain their own callbacks for late upload completion.
      final config = _uploadConfiguration;
      final upload = widget.attachmentUpload;
      final discard = widget.attachmentDiscard;
      if (config != null && upload != null && discard != null) {
        config
          ..upload = upload
          ..discard = discard;
      }
    }
  }

  void _configureUploads() {
    if (widget.attachmentUpload != null && widget.attachmentDiscard != null) {
      final draft = widget.draft;
      _uploadConfiguration =
          draft?.uploadConfiguration ??
          AttachmentUploadConfiguration(
            upload: widget.attachmentUpload!,
            discard: widget.attachmentDiscard!,
            retainOnUnmount: draft != null,
          );
      _uploadConfiguration!
        ..upload = widget.attachmentUpload!
        ..discard = widget.attachmentDiscard!;
      if (draft != null) {
        draft.uploadConfiguration = _uploadConfiguration;
      }
    } else {
      _uploadConfiguration = null;
    }
  }

  void _discardAllUploads() {
    final config = _uploadConfiguration;
    if (config == null) {
      return;
    }
    // Provider writes are forbidden during didUpdateWidget's build phase.
    // The old provider also auto-disposes as soon as the new scope is watched.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.invalidate(attachmentUploadControllerProvider(config));
      }
    });
  }

  void _bindFocusNode(FocusNode? external) {
    _focus = external ?? FocusNode();
    _ownsFocusNode = external == null;
    _focus.addListener(_onFocusChanged);
  }

  void _unbindFocusNode() {
    _focus.removeListener(_onFocusChanged);
    if (_ownsFocusNode) {
      _focus.dispose();
    }
  }

  /// Teaches the controller which `@[file:…]` names this composer can actually
  /// resolve, so a hand-typed one stays plain text.
  ///
  /// A caller may pass a plain [TextEditingController] (the composer works
  /// perfectly well with one); it simply gets no pill styling.
  void _bindRefStyling() {
    final controller = _controller;
    if (controller is ComposerTextController) {
      final attachments = _attachments;
      controller.isResolved = (name) =>
          attachments.any((a) => a.refName == name);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    widget.draft?.removeListener(_onDraftStateChanged);
    if (widget.controller == null && widget.draft == null) {
      _controller.dispose();
    }
    _unbindFocusNode();
    super.dispose();
  }

  void _onDraftStateChanged() {
    setState(() {});
  }

  void _onControllerChanged() {
    final text = _controller.text;
    final caret = _controller.selection.baseOffset;
    final query =
        detectMentionQuery(text, caret) ?? _argumentQueryAt(text, caret);
    final isEmpty = text.trim().isEmpty;
    final isLong = _isLongDraft(text);
    // A programmatic replace (an edit session swapping the draft out and
    // back) must not be read as the user deleting tokens. The flag is set
    // for the assignment that invoked this listener.
    final preserving = _preservingAttachments;
    if (!preserving && _picked.isNotEmpty) {
      // Drop structured picks whose inserted token has been edited out, so a
      // deleted `#`-reference is never re-emitted on submit.
      final words = _wordsOf(text);
      _picked.removeWhere((p) => !_tokenSurvives(text, words, p.token));
    }
    final droppedRefs = preserving ? false : _pruneDeletedRefs(text);
    if (query != _activeQuery ||
        isEmpty != _isEmpty ||
        isLong != _isLong ||
        droppedRefs) {
      setState(() {
        _activeQuery = query;
        _isEmpty = isEmpty;
        _isLong = isLong;
      });
    }
    if (query != null && !_popupCtrl.isShowing) {
      _popupCtrl.show();
    } else if (query == null && _popupCtrl.isShowing) {
      _popupCtrl.hide();
    }
    _maybeOpenTappedRef(text);
  }

  /// The query a source opens by itself at [caret] (the next argument of a
  /// command it knows), when no trigger character opened one.
  MentionQuery? _argumentQueryAt(String text, int caret) {
    for (final source in widget.sources) {
      final query = source.detect(text, caret);
      if (query != null) {
        return query;
      }
    }
    return null;
  }

  bool get _preservingAttachments {
    final controller = _controller;
    return controller is ComposerTextController &&
        controller.preservingAttachments;
  }

  /// Removes attachments whose inline reference has been edited out of the
  /// text, and reports whether anything went.
  ///
  /// Deleting `@[file:diagram.png]` is how you un-attach something you
  /// referenced in a sentence — the token IS the attachment's presence in the
  /// message, so leaving the file on the submission after the words are gone
  /// would send a file the person removed. Attachments with no reference (a
  /// scratchpad, or a caller that inserts no token) are never pruned.
  bool _pruneDeletedRefs(String text) {
    if (_attachments.isEmpty) {
      return false;
    }
    final removed = _attachments.where((a) {
      final name = a.refName;
      return name != null && !fileRefSurvives(text, fileRefToken(name));
    }).toList();
    if (removed.isEmpty) {
      return false;
    }
    for (final a in removed) {
      _forgetUpload(a.id);
      ref.read(attachmentRegistryProvider.notifier).unregister(a.id);
    }
    _attachments.removeWhere(removed.contains);
    return true;
  }

  // A click INSIDE a reference opens its preview. Detected from the caret
  // landing there rather than from a gesture, because the caret is what the
  // field's own tap handler moves and there is no public seam for hit-testing
  // a character range from outside a `RenderEditable`. The pointer flag is
  // what separates a click from an arrow key walking through the same token —
  // without it, cursoring past a reference would open a tab.
  bool _pointerTapPending = false;

  void _onPointerUp(PointerUpEvent event) {
    _pointerTapPending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pointerTapPending = false;
    });
  }

  void _maybeOpenTappedRef(String text) {
    if (!_pointerTapPending) {
      return;
    }
    final selection = _controller.selection;
    if (!selection.isValid || !selection.isCollapsed) {
      return;
    }
    final offset = selection.baseOffset;
    for (final match in findFileRefs(text)) {
      if (!match.containsOffset(offset)) {
        continue;
      }
      final attachment = _attachmentForRef(match.name);
      if (attachment == null) {
        return;
      }
      _pointerTapPending = false;
      unawaited(openAttachmentPreview(context, ref, attachment));
      return;
    }
  }

  ComposerAttachment? _attachmentForRef(String name) {
    for (final attachment in _attachments) {
      if (attachment.refName == name) {
        return attachment;
      }
    }
    return null;
  }

  /// Adds [incoming] to the composer and writes one inline reference per item
  /// at the caret.
  ///
  /// Both halves happen together on purpose: the chip says the file is coming
  /// along, and the reference says WHERE in the sentence it belongs. Attaching
  /// three screenshots and writing "the second one is wrong" is a message
  /// nobody can act on; "⟦shot-2.png⟧ is wrong" is.
  ///
  /// De-duplicated by id, so dropping the same file twice is one attachment —
  /// unlike a pasted picture, which carries a fresh id each time because two
  /// pastes of one screenshot are two deliberate acts.
  void _attach(List<ComposerAttachment> incoming) {
    if (incoming.isEmpty) {
      return;
    }
    final taken = {
      for (final a in _attachments)
        if (a.refName != null) a.refName!,
    };
    final added = <ComposerAttachment>[];
    final tokens = <String>[];
    for (final attachment in incoming) {
      if (_attachments.any((a) => a.id == attachment.id)) {
        continue;
      }
      final refName = uniqueFileRefName(
        attachment.path ?? attachment.label,
        taken,
      );
      taken.add(refName);
      final resolved = attachment.copyWith(
        refName: refName,
        // A desktop drop usually reports no type at all, so infer it from the
        // name before anything downstream has to guess twice.
        mimeType: attachment.mimeType ?? mediaTypeForFileName(attachment.label),
      );
      added.add(resolved);
      tokens.add(fileRefToken(refName));
    }
    if (added.isEmpty) {
      return;
    }
    _attachments.addAll(added);
    ref.read(attachmentRegistryProvider.notifier).register(added);
    _insertAtCaret(tokens.join(' '));
    final config = _uploadConfiguration;
    if (config != null && !ref.read(isDemoServerProvider)) {
      final uploads = ref.read(
        attachmentUploadControllerProvider(config).notifier,
      );
      for (final a in added) {
        // @ menu choices are server-side checkout references, not local files.
        if (a.payload == null && a.kind != 'scratchpad') {
          uploads.add(a);
        }
      }
    }
    setState(() {});
  }

  /// Splices [snippet] in at the caret, space-separated from its neighbours.
  ///
  /// One edit for the whole insertion (not one per file): each
  /// `TextEditingValue` write is an undo step, and a four-file drop should be
  /// one press of ⌘Z, not four.
  void _insertAtCaret(String snippet) {
    final text = _controller.text;
    final selection = _controller.selection;
    final start = selection.isValid
        ? selection.start.clamp(0, text.length)
        : text.length;
    final end = selection.isValid
        ? selection.end.clamp(start, text.length)
        : text.length;
    final needsLeadingSpace =
        start > 0 && !_isWhitespace(text.codeUnitAt(start - 1));
    final insertion = '${needsLeadingSpace ? ' ' : ''}$snippet ';
    _controller.value = TextEditingValue(
      text: text.substring(0, start) + insertion + text.substring(end),
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  /// Accepts everything a drop produced.
  Future<void> _handleDrop(ComposerDrop drop) async {
    final text = drop.text;
    // Text-only drops (a selection dragged out of a browser or an editor) are
    // inserted verbatim — a drop is a paste with a destination.
    if (drop.attachments.isEmpty && text != null && text.isNotEmpty) {
      final trimmed = text.trim();
      if (!(isLongPaste(trimmed) && _attachPastedText(trimmed))) {
        _insertAtCaret(trimmed);
      }
      return;
    }
    _attach(drop.attachments);
  }

  /// Whether the draft is long enough that the expand toggle earns its place
  /// in the toolbar: a few lines, or a paragraph that wraps to them.
  static bool _isLongDraft(String text) {
    if (text.length >= 240) {
      return true;
    }
    var breaks = 0;
    for (var i = 0; i < text.length; i++) {
      if (text.codeUnitAt(i) == 0x0A && ++breaks >= 3) {
        return true;
      }
    }
    return false;
  }

  /// Receives a long insertion from [LongPasteFormatter] and attaches it once
  /// the field has settled back on its previous value.
  ///
  /// Only composers that can upload a file take this path; elsewhere the text
  /// lands inline, where it can at least still be sent.
  bool _divertLongPaste(String text) {
    if (_uploadConfiguration == null) {
      return false;
    }
    // The formatter runs inside the field's own edit; writing the controller
    // there would be overwritten by the value the formatter returns.
    scheduleMicrotask(() {
      if (mounted) {
        _attachPastedText(text);
      }
    });
    return true;
  }

  /// Attaches [text] as a plain-text file, referenced at the caret like any
  /// other attachment, so the agent opens it as a file instead of the prompt
  /// burying the question under it. Returns false when this composer cannot
  /// upload one.
  bool _attachPastedText(String text) {
    if (_uploadConfiguration == null) {
      return false;
    }
    final bytes = utf8.encode(text);
    _attach([
      ComposerAttachment(
        id: 'paste:$_nextAttachmentId',
        kind: 'file',
        label: kLongPasteFileName,
        bytes: bytes,
        mimeType: 'text/plain',
        sizeBytes: bytes.length,
      ),
    ]);
    return true;
  }

  /// ⌘/Ctrl+Shift+V: pastes the clipboard's text inline whatever its length,
  /// for the times a long paste belongs in the prompt itself.
  Future<void> _pasteInline() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (!mounted || text == null || text.isEmpty) {
      return;
    }
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid
        ? selection.start.clamp(0, value.text.length)
        : value.text.length;
    final end = selection.isValid
        ? selection.end.clamp(start, value.text.length)
        : value.text.length;
    final caret = start + text.length;
    _controller.value = TextEditingValue(
      text: value.text.replaceRange(start, end, text),
      selection: TextSelection.collapsed(offset: caret),
    );
    _revealCaret(caret);
  }

  /// Asks the host to expand or collapse, keeping the caret in the field —
  /// clicking the toggle would otherwise leave focus on the button.
  void _setExpanded(bool expanded) {
    final onChanged = widget.onExpandedChanged;
    if (onChanged == null || widget.expanded == expanded) {
      return;
    }
    onChanged(expanded);
    _focus.requestFocus();
  }

  void _onFocusChanged() {
    if (_composerFocused != _focus.hasFocus) {
      setState(() {
        _composerFocused = _focus.hasFocus;
        if (_composerFocused) {
          _parked = false;
        }
      });
    }
  }

  void _selectSuggestion(MentionSuggestion suggestion) {
    final q = _activeQuery;
    if (q == null) {
      return;
    }
    // A picked FILE becomes the same `@[file:…]` reference a drop or the `[+]`
    // picker produces, rather than the raw relative path the source proposes.
    // One vocabulary for "this file, here in the sentence": the three ways of
    // naming a file used to insert three different things, and only one of
    // them was clickable.
    final path = suggestion.payload?['path'] as String?;
    final isDirectory = suggestion.payload?['isDirectory'] as bool? ?? false;
    final isFileRef = suggestion.kind == 'file' && path != null && !isDirectory;
    if (isFileRef) {
      _replaceQuery(q, '');
      setState(() => _activeQuery = null);
      if (_popupCtrl.isShowing) {
        _popupCtrl.hide();
      }
      final name = p.basename(path);
      _attach([
        ComposerAttachment(
          id: 'file:$path',
          kind: 'file',
          label: name,
          path: path,
          mimeType: mediaTypeForFileName(name),
          payload: suggestion.payload,
        ),
      ]);
      return;
    }
    final text = _controller.text;
    final before = text.substring(0, q.start);
    final after = text.substring(q.end);
    final newText = '$before${suggestion.replacement}$after';
    final cursor = (before + suggestion.replacement).length;
    _controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: cursor),
    );
    // A pick closes the popup, unless it leads into the next step of a
    // command: `/schedule ` goes straight on to when it fires.
    final next = _argumentQueryAt(newText, cursor);
    setState(() => _activeQuery = next);
    if (next == null && _popupCtrl.isShowing) {
      _popupCtrl.hide();
    } else if (next != null && !_popupCtrl.isShowing) {
      _popupCtrl.show();
    }
    // A DIRECTORY falls through with the plain-path insertion above: it is a
    // place to look, not a file to preview or upload.
    if (suggestion.kind == 'scratchpad') {
      final scratchpadId = suggestion.payload?['scratchpadId'] as String?;
      if (scratchpadId != null) {
        _attachments.add(
          ComposerAttachment(
            id: 'scratchpad:$scratchpadId',
            kind: 'scratchpad',
            label: 'notes',
            payload: suggestion.payload,
          ),
        );
        setState(() {});
      }
    } else if (suggestion.kind == 'ticket' ||
        suggestion.kind == 'pr' ||
        suggestion.kind == 'meeting' ||
        suggestion.kind == 'document') {
      // `#` entity references and `@[doc:...]` document references: keep the
      // structured pick so its payload (the real entity id) reaches the
      // submission; the inline token alone may lack metadata like documentKind.
      _picked.add((
        mention: ResolvedMention(
          kind: suggestion.kind,
          label: suggestion.label,
          start: q.start,
          end: cursor,
          payload: suggestion.payload,
        ),
        token: suggestion.replacement.trim(),
      ));
    }
  }

  /// Replaces the live mention query (`@part`) with [replacement], leaving the
  /// caret just after it.
  void _replaceQuery(MentionQuery query, String replacement) {
    final text = _controller.text;
    final start = query.start.clamp(0, text.length);
    final end = query.end.clamp(start, text.length);
    _controller.value = TextEditingValue(
      text: text.substring(0, start) + replacement + text.substring(end),
      selection: TextSelection.collapsed(offset: start + replacement.length),
    );
  }

  void _dismissPopup() {
    if (_popupCtrl.isShowing) {
      _popupCtrl.hide();
    }
    setState(() => _activeQuery = null);
  }

  /// Attaches clipboard files/images alongside the field's ordinary text paste.
  Future<void> _tryPasteAttachments() async {
    final scope = widget.attachmentScope;
    final snapshot = await readHostClipboard(
      maxImageBytes: null,
      maxFileBytes: kMaxDroppedImageBytes,
    );
    if (!mounted || scope != widget.attachmentScope) {
      return;
    }
    if (snapshot.files.isNotEmpty) {
      _attach([
        for (final file in snapshot.files)
          ComposerAttachment(
            id: 'paste:$_nextAttachmentId',
            kind:
                (file.mediaType ?? mediaTypeForFileName(file.name) ?? '')
                    .startsWith('image/')
                ? 'image'
                : 'file',
            label: file.name,
            bytes: file.bytes,
            mimeType: file.mediaType ?? mediaTypeForFileName(file.name),
            sizeBytes: file.sizeBytes ?? file.bytes.length,
          ),
      ]);
      return;
    }
    final bytes = snapshot.imageBytes;
    if (bytes == null) {
      return;
    }
    final mimeType = snapshot.imageMediaType ?? 'image/png';
    final extension = mimeType.split('/').last;
    _attach([
      ComposerAttachment(
        id: 'paste:$_nextAttachmentId',
        kind: 'image',
        label: 'pasted.$extension',
        bytes: bytes,
        mimeType: mimeType,
        sizeBytes: snapshot.imageSizeBytes ?? bytes.length,
      ),
    ]);
  }

  Future<void> _pickFiles() async {
    // The demo has no real files to offer and writes nothing to the host:
    // a mock picker hands back the demo world's fictional documents, and the
    // send path records them by name without ever moving bytes.
    if (ref.read(isDemoServerProvider)) {
      final picked = await showDemoFilePicker(context);
      if (picked.isEmpty || !mounted) {
        return;
      }
      _attach([
        for (final file in picked)
          ComposerAttachment(
            id: 'demo:${file.name}',
            kind: file.imageBytes != null ? 'image' : 'file',
            label: file.name,
            bytes: file.imageBytes,
            mimeType: file.mimeType,
            sizeBytes: file.sizeBytes,
          ),
      ]);
      return;
    }
    final scope = widget.attachmentScope;
    final files = await openFiles();
    for (final file in files) {
      if (!mounted || scope != widget.attachmentScope) {
        return;
      }
      final name = file.name;
      final mimeType = file.mimeType ?? mediaTypeForFileName(name);
      int? size;
      try {
        size = await file.length();
      } on Object {
        // The upload controller will report an unreadable file.
      }
      Uint8List? bytes;
      if (kIsWeb && (size == null || size <= kMaxDroppedImageBytes)) {
        try {
          final buffer = BytesBuilder(copy: false);
          await for (final chunk in file.openRead(
            0,
            kMaxDroppedImageBytes + 1,
          )) {
            if (buffer.length + chunk.length > kMaxDroppedImageBytes) {
              size = kMaxDroppedImageBytes + 1;
              break;
            }
            buffer.add(chunk);
          }
          if (size == null || size <= kMaxDroppedImageBytes) {
            bytes = buffer.takeBytes();
          }
        } on Object {
          // A visible failed card is preferable to silently losing the file.
        }
      }
      if (!mounted || scope != widget.attachmentScope) {
        return;
      }
      _attach([
        ComposerAttachment(
          id: 'picker:$_nextAttachmentId',
          kind: (mimeType ?? '').startsWith('image/') ? 'image' : 'file',
          label: name,
          path: kIsWeb ? null : file.path,
          bytes: bytes,
          mimeType: mimeType,
          sizeBytes: size ?? bytes?.length,
        ),
      ]);
    }
  }

  /// Removes an attachment from the chip strip, taking its inline reference
  /// with it.
  ///
  /// Both directions are wired (deleting the token drops the attachment, in
  /// [_pruneDeletedRefs]) because they are one fact stated twice: leaving an
  /// orphan `@[file:…]` behind would read as an attachment that is still
  /// coming along.
  void _removeAttachment(ComposerAttachment a) {
    _attachments.removeWhere((x) => x.id == a.id);
    _forgetUpload(a.id);
    ref.read(attachmentRegistryProvider.notifier).unregister(a.id);
    final refName = a.refName;
    if (refName != null) {
      _removeToken(fileRefToken(refName));
    }
    setState(() {});
  }

  void _forgetUpload(String id) {
    final config = _uploadConfiguration;
    if (config != null) {
      ref.read(attachmentUploadControllerProvider(config).notifier).remove(id);
    }
  }

  void _retryAttachment(ComposerAttachment a) {
    final config = _uploadConfiguration;
    if (config != null) {
      ref.read(attachmentUploadControllerProvider(config).notifier).retry(a.id);
    }
  }

  /// Deletes [token] from the draft, plus one adjacent space so removing a
  /// reference mid-sentence does not leave a double gap behind.
  void _removeToken(String token, {TextEditingController? controller}) {
    final target = controller ?? _controller;
    final text = target.text;
    final at = text.indexOf(token);
    if (at < 0) {
      return;
    }
    var end = at + token.length;
    if (end < text.length && _isWhitespace(text.codeUnitAt(end))) {
      end++;
    }
    final caret = target.selection.baseOffset;
    final next = text.substring(0, at) + text.substring(end);
    final removed = end - at;
    target.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(
        offset: (caret > end ? caret - removed : at).clamp(0, next.length),
      ),
    );
  }

  Map<String, ComposerAttachment> get _stagedAttachments {
    final config = _uploadConfiguration;
    return config == null
        ? const {}
        : ref.read(attachmentUploadControllerProvider(config));
  }

  String? get _blockedUploadMessage {
    if (_uploadConfiguration == null || ref.read(isDemoServerProvider)) {
      return null;
    }
    final staged = _stagedAttachments;
    var uploading = false;
    for (final a in _attachments) {
      if (a.payload != null || a.kind == 'scratchpad') {
        continue;
      }
      final status = staged[a.id]?.uploadState;
      if (status == AttachmentUploadState.failed) {
        return AppLocalizations.of(context).composerAttachmentResolveFailures;
      }
      if (status != AttachmentUploadState.ready) {
        uploading = true;
      }
    }
    return uploading
        ? AppLocalizations.of(context).composerAttachmentWaitForUploads
        : null;
  }

  Future<void> _submit() async {
    if (_isSending || _blockedUploadMessage != null) {
      return;
    }
    final scope = widget.attachmentScope;
    final clearOnSubmit = widget.clearOnSubmit;
    if (_dictationBase == null &&
        _controller.text.trim().isEmpty &&
        _attachments.isEmpty) {
      return;
    }
    final draft = widget.draft;
    if (draft != null) {
      draft.sending = true;
    } else {
      setState(() => _sending = true);
    }
    try {
      if (_dictationBase != null) {
        _dictationFinalizing = true;
        final finalText = await ref
            .read(dictationControllerProvider.notifier)
            .stopAndDrain();
        if (!mounted || widget.attachmentScope != scope) {
          return;
        }
        _spliceDictation(finalText);
        _resetDictationSpan();
      }
      if (!mounted || _blockedUploadMessage != null) {
        return;
      }
      final text = _controller.text;
      final controller = _controller;
      final attachments = _attachments;
      final picked = _picked;
      final config = _uploadConfiguration;
      final uploads = config == null
          ? null
          : ref.read(attachmentUploadControllerProvider(config).notifier);
      final words = _wordsOf(text);
      final mentions = <ResolvedMention>[
        ..._extractResolvedMentions(text),
        for (final p in _picked)
          if (_tokenSurvives(text, words, p.token)) p.mention,
      ];
      final staged = _stagedAttachments;
      final submission = ComposerSubmission(
        text: text,
        mentions: mentions,
        attachments: List.unmodifiable([
          for (final a in _attachments)
            (staged[a.id] ?? a).copyWith(
              clearPath: staged[a.id]?.fileId != null,
              clearBytes: staged[a.id]?.fileId != null,
            ),
        ]),
      );
      if (submission.isEmpty) {
        return;
      }
      if (widget.submitGuard?.call(submission) == false) {
        return;
      }
      // Keep the draft while the host confirms its send. A failure must leave
      // the attachment and its upload ready for a retry, not lose either.
      await widget.onSubmit(submission);
      if (draft != null
          ? draft.disposed
          : !mounted ||
                widget.attachmentScope != scope ||
                !identical(_controller, controller)) {
        return;
      }
      if (clearOnSubmit) {
        for (final a in submission.attachments) {
          uploads?.release(a.id);
        }
        attachments.removeWhere(
          (a) => submission.attachments.any((sent) => sent.id == a.id),
        );
        if (controller.text == text) {
          controller.clear();
          picked.clear();
        } else {
          for (final a in submission.attachments) {
            if (a.refName != null) {
              _removeToken(fileRefToken(a.refName!), controller: controller);
            }
          }
        }
        if (mounted && identical(_controller, controller)) {
          _history.reset();
          _resetDictationSpan();
          // The long prompt is sent; the conversation gets its room back.
          if (widget.expanded) {
            widget.onExpandedChanged?.call(false);
          }
        }
      }
    } finally {
      _dictationFinalizing = false;
      if (draft != null) {
        draft.sending = false;
      } else if (mounted && widget.attachmentScope == scope) {
        setState(() => _sending = false);
      }
    }
  }

  /// Applies a dictation [text] update from the mic button as an ATOMIC
  /// pending-span replacement — the whole span is spliced in one edit, never a
  /// whole-field re-parse. [isFinal] commits the span (clears the tracking).
  /// Dropped while force-finalizing on send, so a late partial can't re-open a
  /// committed span.
  void _applyDictationPartial(String text, {required bool isFinal}) {
    if (_dictationFinalizing) {
      return;
    }
    _spliceDictation(text);
    if (isFinal) {
      _resetDictationSpan();
    }
  }

  /// Replaces the tracked dictation span with [text] (separated from preceding
  /// text by a single space when needed), anchoring at the caret on first use.
  void _spliceDictation(String text) {
    final full = _controller.text;
    if (_dictationBase == null) {
      final sel = _controller.selection;
      final caret = sel.isValid ? sel.baseOffset : full.length;
      _dictationBase = caret.clamp(0, full.length);
      _dictationLength = 0;
    }
    final base = _dictationBase!.clamp(0, full.length);
    final end = (base + _dictationLength).clamp(base, full.length);
    final trimmed = text.trim();
    final needsSep =
        trimmed.isNotEmpty &&
        base > 0 &&
        !_isWhitespace(full.codeUnitAt(base - 1));
    final content = trimmed.isEmpty ? '' : (needsSep ? ' $trimmed' : trimmed);
    final newText = full.substring(0, base) + content + full.substring(end);
    _dictationBase = base;
    _dictationLength = content.length;
    _controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: base + content.length),
    );
  }

  void _resetDictationSpan() {
    _dictationBase = null;
    _dictationLength = 0;
  }

  static bool _isWhitespace(int codeUnit) =>
      codeUnit == 0x20 || // space
      codeUnit == 0x09 || // tab
      codeUnit == 0x0A || // LF
      codeUnit == 0x0D; // CR

  // A picked entity reference survives only while its inserted token is still
  // present as a whole, whitespace-delimited word. A raw substring test would
  // let `#42` linger inside a later `#420`, persisting a reference the user
  // removed.
  //
  // [words] is [_wordsOf] the same text, split ONCE per edit: this runs for
  // every pick on every keystroke, and splitting the whole draft per pick
  // (with a fresh RegExp each time) cost picks × draft length per key.
  static bool _tokenSurvives(String text, Set<String> words, String token) {
    if (token.startsWith('@[doc:') && token.endsWith(']')) {
      return text.contains(token);
    }
    return words.contains(token);
  }

  static Set<String> _wordsOf(String text) => text.split(_whitespace).toSet();

  static final RegExp _whitespace = RegExp(r'\s+');

  /// Re-parse the text to surface structural mentions to the caller. Mentions
  /// are detected by trigger char + boundary; we don't store separate spans
  /// because edits would invalidate them.
  List<ResolvedMention> _extractResolvedMentions(String text) {
    final mentions = <ResolvedMention>[];
    for (final m in docRefPattern.allMatches(text)) {
      final docId = m.group(1)!;
      final label = m.group(2)!;
      mentions.add(
        ResolvedMention(
          kind: 'document',
          label: label,
          start: m.start,
          end: m.end,
          payload: {'documentId': docId, 'label': label},
        ),
      );
    }
    final re = RegExp(r'(?<=^|\s)([@#/])(\w[\w\-./]*)');
    for (final m in re.allMatches(text)) {
      final trigger = m.group(1)!;
      final label = m.group(2)!;
      final kind = switch (trigger) {
        // Syntax alone cannot say what `@x` is: a team handle, a path, an
        // agent. Only the host's roster can, so this claims nothing.
        '@' => unresolvedMentionKind,
        '#' => 'space',
        '/' => 'slash',
        _ => 'unknown',
      };
      mentions.add(
        ResolvedMention(kind: kind, label: label, start: m.start, end: m.end),
      );
    }
    return mentions;
  }

  KeyEventResult _onFieldKey(FocusNode node, KeyEvent event) {
    // Escape parked focus on this wrapper. No key is the field's now; Tab and
    // Shift+Tab leave in either direction from where the field sits. This is
    // also the keyboard way past the Tab and Shift+Tab the field keeps for
    // itself (indentation, the plan toggle).
    if (node.hasPrimaryFocus) {
      final kb = HardwareKeyboard.instance;
      if (event is KeyUpEvent ||
          event.logicalKey != LogicalKeyboardKey.tab ||
          kb.isControlPressed ||
          kb.isMetaPressed ||
          kb.isAltPressed) {
        return KeyEventResult.ignored;
      }
      if (kb.isShiftPressed) {
        node.previousFocus();
      } else {
        // Traversal starts from the scope's focused child. From this wrapper
        // the next stop would be the field inside it, so start from the
        // field; only the last request of the frame takes focus.
        _focus
          ..requestFocus()
          ..nextFocus();
      }
      return KeyEventResult.handled;
    }
    final popupKey = _onPopupKey(event);
    if (popupKey != null) {
      return popupKey;
    }
    // Tab / Shift+Tab indent where indentation means something (a code
    // fence, a list item, a multi-line selection), repeats included. Anywhere
    // else the key stays ignored here: plan toggle and focus traversal below.
    if (!_popupCtrl.isShowing &&
        _indentKeys.handle(
              _controller,
              event,
              tabSize: ref.read(tabSizeProvider),
            ) ==
            KeyEventResult.handled) {
      _revealCaret(_controller.selection.extentOffset);
      return KeyEventResult.handled;
    }
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    // Esc closes the popup if open; collapses an expanded composer; abandons
    // a history recall, restoring the parked draft; otherwise blurs the field.
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (_popupCtrl.isShowing) {
        _dismissPopup();
        return KeyEventResult.handled;
      }
      // Before the host's own Escape: collapsing is the smaller step back, and
      // a second press still reaches an edit session's cancel.
      if (widget.expanded && widget.onExpandedChanged != null) {
        _setExpanded(false);
        return KeyEventResult.handled;
      }
      // A host that owns Escape (the edit session) cancels itself before
      // recall runs, so the key cannot restore a parked prompt over the
      // message being edited.
      final onEscape = widget.onEscape;
      if (onEscape != null) {
        onEscape();
        return KeyEventResult.handled;
      }
      final draft = _history.isBrowsing ? _history.abandon() : null;
      if (draft != null) {
        _showHistoryEntry(draft);
        return KeyEventResult.handled;
      }
      // Blurs the field but parks focus on its wrapper rather than dropping it
      // to the scope: the Tab that follows then continues from the composer
      // (see the top of this handler) instead of restarting at the first
      // control of the window.
      node.requestFocus();
      setState(() => _parked = true);
      return KeyEventResult.handled;
    }
    final kb = HardwareKeyboard.instance;
    final command = kb.isMetaPressed || kb.isControlPressed;
    // ⌘/Ctrl+Shift+E grows the composer to its pane for a long prompt, and
    // back.
    if (command &&
        kb.isShiftPressed &&
        event.logicalKey == LogicalKeyboardKey.keyE &&
        widget.onExpandedChanged != null) {
      _setExpanded(!widget.expanded);
      return KeyEventResult.handled;
    }
    // ⌘/Ctrl+Shift+V pastes text inline even when it is long enough that a
    // plain paste would attach it as a file.
    if (command &&
        kb.isShiftPressed &&
        event.logicalKey == LogicalKeyboardKey.keyV) {
      unawaited(_pasteInline());
      return KeyEventResult.handled;
    }
    // Cmd/Ctrl+V with an IMAGE on the clipboard becomes an attachment rather
    // than a paste. Flutter's own paste only knows plain text, so without this
    // a screenshot on the clipboard pastes as nothing at all — the keystroke
    // looks broken. Text pastes are deliberately left to the field: this
    // returns `ignored` unless an image is actually found, so the normal path
    // is untouched (and stays synchronous, which the async read here is not).
    if (event.logicalKey == LogicalKeyboardKey.keyV && command) {
      unawaited(_tryPasteAttachments());
      return KeyEventResult.ignored;
    }
    // Shift+Tab toggles plan mode (PRD 17 §8) on opted-in composers, unless
    // it just outdented above. Handled before traversal so focus stays put. The draft is left alone — the
    // callback flips the conversation's mode.
    final planToggle = widget.onPlanToggle;
    if (planToggle != null &&
        event.logicalKey == LogicalKeyboardKey.tab &&
        HardwareKeyboard.instance.isShiftPressed &&
        !_popupCtrl.isShowing) {
      planToggle();
      return KeyEventResult.handled;
    }
    // Terminal-style ↑/↓ recall through the host-supplied history. Consuming
    // the key here is what keeps the caret from also moving: the framework's
    // default arrow→caret shortcuts live on DefaultTextEditingShortcuts at the
    // app root, which only sees an event every focus ancestor (this wrapper
    // among them) declined.
    final historyResult = _onHistoryKey(event.logicalKey);
    if (historyResult != KeyEventResult.ignored) {
      return historyResult;
    }
    // Shift+Enter inserts a newline when the popup is closed.
    // Plain Enter sends the message, unless the popup has a row to pick:
    // then the key was the popup's and never reaches this line. An open
    // popup with nothing in it (an unknown command, nobody by that name)
    // takes no Enter, so the draft is sent as typed.
    if (event.logicalKey == LogicalKeyboardKey.enter) {
      if (HardwareKeyboard.instance.isShiftPressed) {
        if (!_popupCtrl.isShowing) {
          _insertNewline();
        }
        return KeyEventResult.handled;
      }
      if (!_popupCtrl.isShowing || !_popupKeys.takesEnter) {
        _submit();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  /// Keeps a key the popup already acted on from acting a second time: the
  /// Enter or Tab that picked a row must not also send the draft or move
  /// focus, and the Escape that closed the popup must not also blur the
  /// field. Handled for that event and, for a pick, for the key's repeats
  /// while it stays held. Null when [event] is the field's own.
  KeyEventResult? _onPopupKey(KeyEvent event) {
    final key = event.logicalKey;
    if (_popupKeys.consumed(event)) {
      if (event is KeyDownEvent && _picksARow(key)) {
        _heldPickKey = key;
      }
      return KeyEventResult.handled;
    }
    if (key == _heldPickKey) {
      if (event is KeyRepeatEvent) {
        return KeyEventResult.handled;
      }
      // Released, or pressed afresh after a release this field never heard.
      _heldPickKey = null;
    }
    return null;
  }

  static bool _picksARow(LogicalKeyboardKey key) =>
      key == LogicalKeyboardKey.enter ||
      key == LogicalKeyboardKey.numpadEnter ||
      key == LogicalKeyboardKey.tab;

  /// The platform's own send action for the field. The web reports every
  /// Enter this way as well as through the key event, in either order, so an
  /// Enter that is the popup's is refused on both sides of the pick: before
  /// it (the popup still has a row to give) and after it (the key that
  /// picked is still down).
  void _onFieldSubmitted() {
    if (_popupCtrl.isShowing && _popupKeys.takesEnter) {
      return;
    }
    final held = _heldPickKey;
    if (held != null &&
        HardwareKeyboard.instance.logicalKeysPressed.contains(held)) {
      return;
    }
    _submit();
  }

  /// Inserts a newline at the caret, replacing any selection.
  ///
  /// Applied on the controller so Enter can stay "send". The field only
  /// scrolls the caret into view for edits that arrive through
  /// `EditableText.userUpdateTextEditingValue`, and this path skips that —
  /// once the draft is taller than [Composer.maxInputHeight] the new line
  /// sits below the viewport and the caret disappears.
  void _insertNewline() {
    final text = _controller.text;
    final sel = _controller.selection;
    final caret = sel.start + 1;
    _controller.value = TextEditingValue(
      text: '${text.substring(0, sel.start)}\n${text.substring(sel.end)}',
      selection: TextSelection.collapsed(offset: caret),
    );
    _revealCaret(caret);
  }

  /// Scrolls [offset] into the field's viewport after the next layout, for
  /// edits made on the controller (which skip the field's own reveal).
  void _revealCaret(int offset) {
    final position = TextPosition(offset: offset);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      // The focus node is attached to the field's inner Focus, a descendant
      // of EditableText, so the state is an ancestor of its context.
      final editable = _focus.context
          ?.findAncestorStateOfType<EditableTextState>();
      if (editable == null || !editable.mounted) {
        return;
      }
      editable.bringIntoView(position);
    });
  }

  /// Handles ↑/↓ for terminal-style recall through the host-supplied
  /// history; returns [KeyEventResult.ignored] when the key belongs to the
  /// field. Consuming the key here is what keeps the caret from also moving:
  /// the framework's default arrow→caret shortcuts live on
  /// `DefaultTextEditingShortcuts` at the app root, which only sees an event
  /// every focus ancestor (this wrapper among them) declined.
  KeyEventResult _onHistoryKey(LogicalKeyboardKey key) {
    final history = widget.history;
    if (history == null ||
        history.isEmpty ||
        _popupCtrl.isShowing ||
        // A live dictation span is tracked by offsets into the current text;
        // swapping the whole field out from under it would corrupt the span.
        _dictationBase != null) {
      return KeyEventResult.ignored;
    }
    final isUp = key == LogicalKeyboardKey.arrowUp;
    final isDown = key == LogicalKeyboardKey.arrowDown;
    if (!isUp && !isDown) {
      return KeyEventResult.ignored;
    }
    // Modifier chords keep their text-editing meaning (Shift+↑ selects,
    // Alt/Cmd+↑ jumps to the document start) — recall is the bare key only.
    final kb = HardwareKeyboard.instance;
    if (kb.isShiftPressed ||
        kb.isAltPressed ||
        kb.isControlPressed ||
        kb.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final entry = isUp
        ? _history.up(
            history,
            text: _controller.text,
            selection: _controller.selection,
          )
        : _history.down(history);
    if (entry == null) {
      return KeyEventResult.ignored;
    }
    _showHistoryEntry(entry);
    return KeyEventResult.handled;
  }

  /// Shows one recalled entry, caret at the end — a recalled prompt is
  /// something you edit from the tip, the same as having just typed it.
  void _showHistoryEntry(String entry) {
    _controller.value = TextEditingValue(
      text: entry,
      selection: TextSelection.collapsed(offset: entry.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final controller = _controller;
    if (controller is ComposerTextController) {
      // Refreshed here rather than watched: the pill color has to follow a
      // theme switch, and reading tokens inside `buildTextSpan` would cost a
      // `dependOnInheritedWidget` lookup on every keystroke instead.
      controller.tokens = ds;
      controller.paintsCommand = widget.sources.any(
        (source) => source.triggers.contains(MentionTrigger.slash),
      );
    }
    final config = _uploadConfiguration;
    final staged = config == null
        ? const <String, ComposerAttachment>{}
        : ref.watch(attachmentUploadControllerProvider(config));
    final visibleAttachments = [
      for (final a in _attachments) staged[a.id] ?? a,
    ];
    final blockedMessage = _blockedUploadMessage;
    // Attached: the top margin belongs to whatever is stacked above (the
    // steering strip draws right down onto this box's top border).
    final margin = widget.attachedTop
        ? _composerMargin.copyWith(top: 0)
        : _composerMargin;
    return OverlayPortal(
      controller: _popupCtrl,
      overlayChildBuilder: (overlayContext) {
        final query = _activeQuery;
        if (query == null) {
          return const SizedBox.shrink();
        }
        // Position the popup so its bottom-start meets the top-start of the
        // box's content, i.e. floats just above everything in the box: the
        // banner and the attachments stay readable under it. The offset
        // lines its edge up with the field's text (4px in) and lets it sit
        // on the box's top border. Wrapping in Positioned(width:…) keeps the
        // follower's bounding box tight to the popup so the bottom-start
        // anchor lines up with the popup's actual edge — not the overlay's
        // edge — which is what was previously breaking placement.
        final direction = Directionality.of(overlayContext);
        return Positioned(
          width: 380,
          child: CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: Offset(direction == TextDirection.rtl ? -4 : 4, -4),
            followerAnchor: AlignmentDirectional.bottomStart.resolve(direction),
            targetAnchor: AlignmentDirectional.topStart.resolve(direction),
            child: MentionPopup(
              query: query,
              sources: widget.sources,
              keys: _popupKeys,
              onSelect: _selectSuggestion,
              onDismiss: _dismissPopup,
            ),
          ),
        );
      },
      child: ComposerDropTarget(
        key: ValueKey(widget.attachmentScope),
        onDrop: _handleDrop,
        // The same value the box below uses as its margin, handed over
        // rather than copied, so the drop ring cannot drift off the border.
        insets: margin,
        child: LayoutBuilder(
          // Expanded, the box fills the height its host hands it; that needs a
          // bounded height, so a host that cannot give one gets the collapsed
          // layout instead of an unbounded-flex error. Always present, so
          // toggling never restructures the tree above the field.
          builder: (context, constraints) => _buildBox(
            context,
            ds: ds,
            margin: margin,
            fill: widget.expanded && constraints.hasBoundedHeight,
            visibleAttachments: visibleAttachments,
            blockedMessage: blockedMessage,
          ),
        ),
      ),
    );
  }

  Widget _buildBox(
    BuildContext context, {
    required DesignSystemTokens ds,
    required EdgeInsets margin,
    required bool fill,
    required List<ComposerAttachment> visibleAttachments,
    required String? blockedMessage,
  }) {
    final field = Focus(
      // Never a Tab stop of its own; Escape parks focus here on purpose.
      skipTraversal: true,
      onFocusChange: (focused) {
        if (!focused && _parked) {
          setState(() => _parked = false);
        }
      },
      onKeyEvent: _onFieldKey,
      // Notes that the next caret move came from a POINTER, which is what
      // separates clicking a reference from arrowing over it. Listener, not
      // GestureDetector: this must observe without entering the arena, where
      // it would compete with the field's own tap-to-place-caret recognizer.
      child: Listener(
        onPointerUp: _onPointerUp,
        // ⌘←/⌘→ (Home/End elsewhere) stop at the typed line's ends, not at
        // a soft wrap — the same "line" ↑ recall uses.
        child: Actions(
          actions: _lineActions,
          child: CcTextField(
            controller: _controller,
            focusNode: _focus,
            // Unbounded lines: the box below caps the HEIGHT, so the field
            // grows line by line to a share of the pane and scrolls past it.
            maxLines: null,
            minLines: fill ? null : widget.minLines,
            expands: fill,
            textInputAction: TextInputAction.send,
            textStyle: CcTypography.body.copyWith(color: ds.textPrimary),
            inputFormatters: [
              _longPaste,
              const PasteLinkFormatter(),
              const AutoWrapSelectionFormatter(),
            ],
            onSubmitted: (_) => _onFieldSubmitted(),
            hintText: widget.hint,
            chromeless: true,
          ),
        ),
      ),
    );
    final maxInputHeight = math.max(
      _minInputCap,
      widget.maxInputHeight ?? MediaQuery.sizeOf(context).height * 0.4,
    );
    return AnimatedContainer(
      duration: CcMotion.fast,
      margin: margin,
      decoration: BoxDecoration(
        color: ds.bgPrimary,
        borderRadius: AppRadii.brMd,
        border: Border.all(
          // The accent is the focus color everywhere else (it is what
          // `CcInputTokens.borderFocused` resolves to), so the composer, the
          // most-focused surface in the app, uses it too.
          color: _composerFocused || _parked ? ds.accent : ds.borderSecondary,
          width: 1,
        ),
        boxShadow: [
          // A calm focus cue: a soft, low-alpha bloom rather than a loud glow,
          // so the composer stays composed when active.
          if (_composerFocused)
            BoxShadow(color: ds.accent.withValues(alpha: 0.12), blurRadius: 5),
          ...AppShadows.soft,
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
        // The suggestion list hangs off the content's top edge.
        child: CompositedTransformTarget(
          link: _link,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
            children: [
              // A banner brings its own gap to the field: one that shows only
              // some of the time must not leave the gap behind.
              ?widget.banner,
              if (visibleAttachments.isNotEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 6),
                  child: AttachmentStrip(
                    attachments: visibleAttachments,
                    onRemove: _removeAttachment,
                    onRetry: _retryAttachment,
                    onOpen: (a) =>
                        unawaited(openAttachmentPreview(context, ref, a)),
                  ),
                ),
              if (blockedMessage != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: 6,
                    start: 4,
                  ),
                  child: Text(
                    blockedMessage,
                    style: CcTypography.caption.copyWith(
                      color: ds.textSecondary,
                    ),
                  ),
                ),
              // One wrapper either way, so the field (and its text input
              // connection) stays mounted when the host toggles expansion: flex 0
              // lays out at content size under the cap; flex 1 fills the box.
              Flexible(
                flex: fill ? 1 : 0,
                fit: FlexFit.tight,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: fill ? double.infinity : maxInputHeight,
                  ),
                  // Text sits on the input inset DESIGN.md sets (12px from the
                  // border, 10px from the top); the toolbar's square buttons
                  // keep the box's tighter 8px so their edges frame the corner.
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 4, 0),
                    child: field,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              ComposerToolbar(
                leading: widget.leading,
                trailing: widget.trailing,
                sending: _isSending,
                canSend:
                    !_isEmpty ||
                    _attachments.isNotEmpty ||
                    _dictationBase != null,
                showStop:
                    widget.isBusy &&
                    _isEmpty &&
                    _attachments.isEmpty &&
                    widget.onStop != null,
                onStop: widget.onStop,
                enableFilePicker: widget.enableFilePicker,
                onPickFiles: _pickFiles,
                onSubmit: _submit,
                blockedMessage: blockedMessage,
                composerFocused: _composerFocused,
                onDictationPartial: _applyDictationPartial,
                expanded: widget.expanded,
                onToggleExpanded:
                    widget.onExpandedChanged != null &&
                        (widget.expanded || _isLong)
                    ? () => _setExpanded(!widget.expanded)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
