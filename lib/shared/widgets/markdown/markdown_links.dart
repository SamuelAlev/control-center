import 'package:cc_domain/features/navigation/domain/app_destination.dart';
import 'package:control_center/shared/utils/open_url.dart';

/// Opens a page of the app by its path. Set once by the router
/// ([inAppLinkOpener]); null where no router runs (a popup window, a test).
typedef InAppLinkOpener = void Function(String location);

/// How [openMarkdownLink] opens a page of the app. The router sets it; a
/// top-level seam because the markdown widgets memoize on the handler's
/// identity and so cannot be handed a closure over a `BuildContext`.
InAppLinkOpener? inAppLinkOpener;

/// The `onTapLink` for markdown that isn't bound to a GitHub repo (chat
/// transcripts, artifacts, notes): opens a page of the app in place, hands
/// an openable link to the system browser and ignores everything else.
///
/// A top-level function on purpose: the markdown widgets memoize on the
/// handler's identity, so a fresh closure per build would defeat the cache.
void openMarkdownLink(String url) {
  if (isInAppMarkdownLink(url)) {
    inAppLinkOpener?.call(url.trim());
    return;
  }
  if (isOpenableMarkdownLink(url)) {
    openExternalUrl(url);
  }
}

/// Whether [url] is a path to a page of the app an agent may point to
/// (`show_in_app`): a bare path of the page index, nothing else. Opening one
/// only navigates; every page still applies its own access rules.
bool isInAppMarkdownLink(String url) => isAppDestinationLocation(url.trim());

/// Whether [url] is safe to hand to the OS handler. Link targets come from
/// agent output and other untrusted text, so only web and mail links pass;
/// `file:`, `javascript:` and custom app schemes could launch local software,
/// and relative or fragment-only targets have nothing to resolve against.
bool isOpenableMarkdownLink(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null) {
    return false;
  }
  return switch (uri.scheme.toLowerCase()) {
    'http' || 'https' => uri.host.isNotEmpty,
    'mailto' => uri.path.isNotEmpty,
    _ => false,
  };
}
