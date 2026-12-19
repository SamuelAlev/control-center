import Cocoa

/// Puts dictated text at the caret of whichever app is in front.
///
/// The text goes onto the general pasteboard, Command-V is posted, and the
/// pasteboard's earlier content is put back once the app in front has had
/// time to read it. Posting a key to another app needs the Accessibility
/// permission; without it the text is left on the pasteboard and the caller
/// is told it was only copied.
enum SystemPaste {
  /// Virtual key code of V on an ANSI layout (`kVK_ANSI_V`).
  private static let vKey: CGKeyCode = 9

  /// Returns whether the paste keystroke was sent.
  static func paste(_ text: String, restoreAfterMs: Int) -> Bool {
    let pasteboard = NSPasteboard.general
    let trusted = AXIsProcessTrusted()
    let saved = trusted ? snapshot(pasteboard) : []

    pasteboard.clearContents()
    pasteboard.setString(text, forType: .string)
    guard trusted else {
      return false
    }
    let written = pasteboard.changeCount

    let source = CGEventSource(stateID: .combinedSessionState)
    guard
      let down = CGEvent(keyboardEventSource: source, virtualKey: vKey, keyDown: true),
      let up = CGEvent(keyboardEventSource: source, virtualKey: vKey, keyDown: false)
    else {
      return false
    }
    // Explicit flags: the shortcut that ended the dictation may still be held,
    // and its modifiers must not join the paste.
    down.flags = .maskCommand
    up.flags = .maskCommand
    down.post(tap: .cghidEventTap)
    up.post(tap: .cghidEventTap)

    DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(restoreAfterMs)) {
      // Something else was copied meanwhile: that is the clipboard now.
      guard pasteboard.changeCount == written else {
        return
      }
      pasteboard.clearContents()
      if !saved.isEmpty {
        pasteboard.writeObjects(saved)
      }
    }
    return true
  }

  /// A copy of every item on [pasteboard], in every type it carries.
  private static func snapshot(_ pasteboard: NSPasteboard) -> [NSPasteboardItem] {
    (pasteboard.pasteboardItems ?? []).map { item in
      let copy = NSPasteboardItem()
      for type in item.types {
        if let data = item.data(forType: type) {
          copy.setData(data, forType: type)
        }
      }
      return copy
    }
  }
}
