#include "system_paste.h"

#include <dlfcn.h>
#include <sys/wait.h>

#include <initializer_list>

#include <gtk/gtk.h>
#ifdef GDK_WINDOWING_X11
#include <X11/Xlib.h>
#include <X11/keysym.h>
#include <gdk/gdkx.h>
#endif

namespace {

#ifdef GDK_WINDOWING_X11
using XTestFakeKeyEventFn = int (*)(Display*, unsigned int, Bool,
                                    unsigned long);

// XTestFakeKeyEvent from libXtst, or nullptr where the library is absent.
XTestFakeKeyEventFn LoadXTest() {
  static XTestFakeKeyEventFn fake_key = []() -> XTestFakeKeyEventFn {
    void* library = dlopen("libXtst.so.6", RTLD_LAZY | RTLD_LOCAL);
    if (library == nullptr) {
      return nullptr;
    }
    return reinterpret_cast<XTestFakeKeyEventFn>(
        dlsym(library, "XTestFakeKeyEvent"));
  }();
  return fake_key;
}

// The app's X display, or nullptr when it runs on another backend.
Display* X11Display() {
  GdkDisplay* display = gdk_display_get_default();
  if (display == nullptr || !GDK_IS_X11_DISPLAY(display)) {
    return nullptr;
  }
  return gdk_x11_display_get_xdisplay(display);
}

bool SendWithXTest() {
  Display* display = X11Display();
  XTestFakeKeyEventFn fake_key = LoadXTest();
  if (display == nullptr || fake_key == nullptr) {
    return false;
  }
  const auto key = [display, fake_key](KeySym symbol, Bool press) {
    const KeyCode code = XKeysymToKeycode(display, symbol);
    if (code != 0) {
      fake_key(display, code, press, CurrentTime);
    }
  };
  // The shortcut that ended the dictation may still be held, and
  // Ctrl+Shift+V or Ctrl+Alt+V is not paste. Releasing a key that is not
  // down does nothing.
  for (const KeySym modifier :
       {XK_Shift_L, XK_Shift_R, XK_Alt_L, XK_Alt_R, XK_Super_L, XK_Super_R}) {
    key(modifier, False);
  }
  key(XK_Control_L, True);
  key(XK_v, True);
  key(XK_v, False);
  key(XK_Control_L, False);
  XFlush(display);
  return true;
}
#endif  // GDK_WINDOWING_X11

bool OnWayland() {
  const gchar* wayland = g_getenv("WAYLAND_DISPLAY");
  return wayland != nullptr && *wayland != '\0';
}

bool HasProgram(const gchar* name) {
  g_autofree gchar* path = g_find_program_in_path(name);
  return path != nullptr;
}

bool Run(const gchar* const* argv) {
  gint status = 0;
  g_autoptr(GError) error = nullptr;
  const gboolean spawned = g_spawn_sync(
      nullptr, const_cast<gchar**>(argv), nullptr,
      static_cast<GSpawnFlags>(G_SPAWN_SEARCH_PATH |
                               G_SPAWN_STDOUT_TO_DEV_NULL |
                               G_SPAWN_STDERR_TO_DEV_NULL),
      nullptr, nullptr, nullptr, nullptr, &status, &error);
  return spawned && WIFEXITED(status) && WEXITSTATUS(status) == 0;
}

bool SendWithHelper() {
  if (HasProgram("wtype")) {
    const gchar* const argv[] = {"wtype", "-M", "ctrl", "-k",   "v",
                                 "-m",    "ctrl", nullptr};
    if (Run(argv)) {
      return true;
    }
  }
  if (HasProgram("ydotool")) {
    // Linux input key codes: 29 is left Control, 47 is V.
    const gchar* const argv[] = {"ydotool", "key",  "29:1", "47:1",
                                 "47:0",    "29:0", nullptr};
    return Run(argv);
  }
  return false;
}

}  // namespace

bool SystemPasteAvailable() {
  // A Wayland session first, even when this app runs on its X server: XTEST
  // there reaches only the other X clients, and would report a paste that
  // most windows never saw.
  if (OnWayland()) {
    return HasProgram("wtype") || HasProgram("ydotool");
  }
#ifdef GDK_WINDOWING_X11
  if (X11Display() != nullptr) {
    return LoadXTest() != nullptr;
  }
#endif
  return false;
}

bool SystemPasteSend() {
  if (OnWayland()) {
    return SendWithHelper();
  }
#ifdef GDK_WINDOWING_X11
  if (X11Display() != nullptr) {
    return SendWithXTest();
  }
#endif
  return false;
}
