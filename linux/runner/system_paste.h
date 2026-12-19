#ifndef RUNNER_SYSTEM_PASTE_H_
#define RUNNER_SYSTEM_PASTE_H_

// Typing Ctrl+V into whichever window has the keyboard, for dictating into
// another app (lib/app/tray/native_system_dictation_host.dart).
//
// On X11 the keystroke goes through the XTEST extension, loaded at run time
// so the app neither links nor requires libXtst. A Wayland compositor lets no
// client type into another, so there the keystroke is handed to a helper the
// person has installed: `wtype` (compositors with the virtual-keyboard
// protocol: Sway, Hyprland, KDE) or `ydotool` (any, through its daemon).

// Whether SystemPasteSend has a way to send the keystroke on this session.
bool SystemPasteAvailable();

// Sends Ctrl+V. False when nothing could send it.
bool SystemPasteSend();

#endif  // RUNNER_SYSTEM_PASTE_H_
