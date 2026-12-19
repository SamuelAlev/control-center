# Releasing Control Center

[`.github/workflows/release.yml`](.github/workflows/release.yml) builds macOS (Apple Silicon), Windows (x64 and native ARM64) and Linux (x86_64) in parallel, then creates a **draft** GitHub Release. Review it before publishing; draft assets are invisible to the updater feeds.

CI and release workflows use GitHub's [native background steps](https://github.blog/changelog/2026-06-25-actions-steps-can-now-be-run-in-parallel/) and [self-repository action references](https://github.blog/changelog/2026-07-30-reference-same-repository-actions-with-self-repository-syntax/).

## Cut a release

1. Update `version:` in `pubspec.yaml` and sync the unstamped defaults in `packages/cc_domain/lib/src/build_info.dart`, `web/deploy.json` and `apps/cc_remote/web/deploy.json`. Keep `gitSha` as `dev` and build timestamps empty. Add the release notes as a blog post, `docs/src/content/blog/v<x>-<y>-<z>.mdx` (the version with dashes), with `version` in its frontmatter. The GitHub Release body is generated from that post, so it must be in the tagged commit. The `version-bump` skill covers this checklist; release builds override the in-app version from the tag. Then run `fvm flutter pub upgrade timezone`, compare the data version in the header of the package's `lib/data/latest_all.dart` with [iana.org/time-zones](https://www.iana.org/time-zones), and name any zone that is still behind in the release notes (today 0.11.2 ships 2026e, and America/Havana's 2026f change is not in it). Wake rules and their cron preview read their zones from that package.
2. Resolve public-distribution prerequisites before triggering the workflow: it pushes GHCR images even while the GitHub Release stays a draft. Commit the changes and wait for CI to pass, then run `git tag v1.2.3 && git push origin main v1.2.3`, or use **Actions → Release → Run workflow** with a version.
3. Check all build jobs, artifacts, `SHA256SUMS.txt`, provenance attestations and release notes in the draft. Publish only after review.

## What gets built

| Platform | Desktop artifact | Standalone server |
| --- | --- | --- |
| macOS arm64 | `Control-Center-<v>-arm64.dmg` (Developer ID signed, notarized, stapled) | `cc_server-<v>-macos-arm64.tar.gz` (signed, notarized) |
| Windows x64 | `Control-Center-<v>-x64-setup.exe` (per-user installer); `Control-Center-<v>-windows-x64.zip` (portable) | `cc_server-<v>-windows-x64.zip` (unsigned) |
| Windows ARM64 | `Control-Center-<v>-arm64-setup.exe` (per-user installer); `Control-Center-<v>-windows-arm64.zip` (portable) | `cc_server-<v>-windows-arm64.zip` (unsigned) |
| Linux x86_64 | `Control-Center-<v>-x86_64.AppImage` (with its `.zsync`) and `.tar.gz` | `cc_server-<v>-linux-x64.tar.gz` |

`appcast.xml`, `appcast-windows.xml` (x64) and `appcast-windows-arm64.xml` (ARM64) are signed update feeds. The `containers` job publishes GHCR `cc-server`, `cc-server-demo`, `cc-webapp`, `cc-remote`, `cc-signaling-server` and `cc-connect` images with SLSA attestations ([Control Center Connect](#control-center-connect)). [`scripts/lib/artifact_names.sh`](scripts/lib/artifact_names.sh) defines the exact artifact set; `make_release.sh` refuses to draft a partial set.

**Windows ARM64** is a native build, not the x64 one under emulation. `build-windows` is a two-leg matrix: x64 on `windows-latest`, ARM64 on GitHub's `windows-11-arm` runner, each compiling the app and every native for its own host (Flutter cannot cross-compile Windows, and `windows_natives.sh` asserts that cargo's host triple, the MSVC environment and its own `x64|arm64` argument agree). The ARM64 leg uploads `windows-arm64` / `cc_server-windows-arm64`; natives.yml seeds a separate ARM64 cache. Its sherpa-onnx archive is the `win-arm64-static-MT-Release-lib` asset (`SHERPA_ONNX_LIB_SHA256_WIN_ARM64`), the tree-sitter grammars and CMake build target ARM64 explicitly, LAME comes from vcpkg's `arm64-windows-static`, and webrtc-audio-processing is compiled with `clang-cl` because its ARM64 denormal code is GCC-style inline assembly that MSVC cannot compile. media-kit's minimal audio libmpv is x86_64-only, so `patches/media_kit_libs_windows_audio@1.0.9.patch` makes the ARM64 build fetch media-kit's aarch64 `libmpv-win32-video-cmake` build instead (LGPL, SHA-256 pinned); only the ARM64 notices list it (`desktop-windows-arm64` role in `gen_third_party_licenses.sh`). `windows_natives.sh`, `verify_natives.sh --arch`, `windows_package.sh` and `cc_server_package.sh` check every PE image's machine type, so an x64 DLL can never satisfy the ARM64 set by name. One Inno script builds both installers (`/DTargetArch=x64|arm64`); they share the AppId and install directory, so the ARM64 installer upgrades an emulated x64 install in place.

**First Windows release:** `build-windows` is enabled but has not produced a shipped artifact. Validate the installer, portable zip and standalone server zip manually before publishing. `scripts/release/windows_natives.sh` uses MSVC: `rift` is absent, so Windows uses `git worktree` as its backend. `cc_inference` links a static-CRT sherpa archive and builds with `RUSTFLAGS=-Ctarget-feature=+crt-static`. Windows is unsigned unless `WINDOWS_CERT` and `WINDOWS_CERT_PWD` are set.

**Native builds are mandatory.** All required FFI binaries are built/staged for both the desktop and server; `scripts/release/verify_natives.sh` and `cc_server_package.sh` reject incomplete artifacts, and `cc_server` refuses to boot without required libraries. macOS/Linux use copy-on-write `rift`; provision fails with `cow_unavailable` where CoW is unavailable, rather than writing to the source checkout via a fallback. Windows uses plain `git worktree`. `cc_inference` statically links one ONNX Runtime, avoiding a separately staged `onnxruntime.dll`; its sherpa-onnx archive is checksum-pinned under `scripts/lib/native_pins.env` and downloaded by `scripts/natives/build_inference.sh`, not Cargo. All external native source hosts must be allowed through the Linux build's blocking `harden-runner` policy (`allowed-endpoints` on each blocking harden-runner step in `.github/workflows/release.yml`). Only on-device models are fetched at runtime; semantic search remains FTS-only until its embedding model is available.

`rhttp` is built from a checksum-pinned pub.dev archive by `scripts/natives/build_rhttp.sh`, independently of Flutter plugin builds. Update its Dart pin, headless patch and native archive version/checksum together, retain `pub.dev:443` in the native-build egress allowlist, and include `librhttp.dylib`, `librhttp.so` or `rhttp.dll` in the corresponding server bundle.

**Managed media is also mandatory.** `scripts/natives/build_media.sh` downloads checksum-pinned FFmpeg/FFprobe and PDFium binaries for macOS ARM64, Linux x64, Windows x64 and Windows ARM64. Only our small PDFium C++ wrapper and resvg-based Rust SVG wrapper are compiled locally; users need no compiler, media tools, fonts or downloads on `PATH`. The adjacent `media/` directory travels with standalone and embedded servers, including Docker. It contains the executables, PDFium library, bundled Manrope/Fira Code fonts, licenses and provenance. `scripts/lib/media.sh` validates versions, architecture, required codecs/filters, notices and platform dependencies both before and after relocation.

Non-macOS FFmpeg/FFprobe archives are downloaded directly from BtbN's [`autobuild-2026-11-30-12-45` release](https://github.com/BtbN/FFmpeg-Builds/releases/tag/autobuild-2026-11-30-12-45), which includes the fix for the [Windows ARM64 startup regression](https://github.com/BtbN/FFmpeg-Builds/issues/675). BtbN retains the last build of each month for two years and the last 14 daily builds; this pin is the November 2026 month-end build, retained until November 2028, and `native_pins_test.dart` rejects daily pins. The release, recipe/source commits and publisher SHA-256 values are recorded in `scripts/lib/native_pins.env` and the generated `ffmpeg-SOURCE.txt`. Keep the executable startup and codec gates enabled: architecture and checksum checks alone cannot detect a broken publisher build. Never replace a dated release pin with the floating `latest` alias.

`dart build cli` bundles the root-level FFI libraries registered by `apps/cc_server/hook/build.dart`; it does not copy `build/natives/media/`. For a runnable local bundle, use `scripts/build_server.sh` (or `scripts/build_server.sh cc_demo_server`): it runs the Dart build and uses `cc_media_stage` to add and verify the complete directory as `bin/media/` beside the server executable. `scripts/run_desktop.sh` completes cached CLI bundles with the same staging step before embedding them. The release packagers, including `scripts/release/cc_server_package.sh`, also stage media explicitly. FFmpeg/FFprobe and `cc_pdf_render`/`cc_svg_render` are subprocess executables; PDFium is the PDF helper's private shared library, and resvg is linked into the SVG helper. The server boot preflight refuses to start without a complete `media/` directory, exactly like a missing native library. Distribute the release-packaged bundle, not the raw Dart CLI output.

**The code mode runner is mandatory too.** `cc_codemode` (`packages/cc_natives/native/codemode`) is a first-party Rust executable that runs model-written JavaScript in QuickJS-NG and confines itself before it reads input (Linux: no_new_privs, rlimits, seccomp, Landlock where available; macOS: a deny-default Seatbelt profile; Windows: an AppContainer of its own per launch, carrying one capability, `controlCenterCodeModeRunner`, in a job with mitigation policies; this has never run on Windows, see the [runner README](packages/cc_natives/native/codemode/README.md#windows)). `scripts/natives/build_codemode.sh` builds it on macOS/Linux into `build/natives/codemode/` and app support; `windows_natives.sh` builds it with `RUSTFLAGS="-Ctarget-feature=+crt-static -Ccontrol-flow-guard"` and `CFLAGS_<triple>=/guard:cf /GS` for QuickJS-NG (`runner/build.rs` refuses a Windows build without them), checks with `dumpbin` that the image is Control Flow Guard instrumented, fails on a `user32.dll`/`gdi32.dll` import (the confined child runs with win32k disabled) and runs its self-test. The child needs read and execute on `cc_codemode.exe` through the capability's ACE: the runner adds it when the user may change the file's DACL; the Windows installer (`windows/installer/control_center.iss`) runs `cc_codemode.exe --grant-runner-access` after copying the files, in per-user and all-users installs, because without the ACE every launch fails with control `runner_access` and code mode is unavailable. The portable zip needs nothing. Every server bundle carries it as `bin/codemode/cc_codemode[.exe]` beside the server executable: `scripts/build_server.sh`, `scripts/run_desktop.sh`, the three desktop packagers and both standalone packagers call `cc_codemode_stage` from `scripts/lib/codemode.sh`, and the Docker image checks it. `cc_codemode_verify` checks presence, architecture, linkage (macOS system libraries only; Linux the C runtime within the glibc floor), that `--version` reports the pinned QuickJS-NG (`CODEMODE_QUICKJS_NG_VERSION` in `native_pins.env`, held to `Cargo.lock` and `PROVENANCE.md` by `native_pins_test.dart`), and that `--self-test` reports a full lockdown on the packaging host. A missing or failing runner fails the build; there is no switch that makes it optional, and the server refuses to boot without it. Run the runner only with its output on a pipe: its zero file-size limit kills it with `SIGXFSZ` if stdout is a file. On macOS both packagers sign it with Developer ID and the hardened runtime and **no entitlements** (it needs none; it must never get `cc_server.entitlements` or the code-server exceptions), then re-run `cc_codemode_verify` on the signed copy; Windows signs `cc_codemode.exe` with the media helpers when `WINDOWS_CERT` is set. `natives.yml` runs `cargo test --locked` for the crate on a cache miss and the self-test on every leg. A host whose kernel or container profile blocks a lockdown control (a stricter Docker seccomp profile, for example) still boots: code mode reports itself unavailable there and nothing else changes.

**Linux runs on the host's glibc.** The AppImage and tarball are built on `ubuntu-22.04`, the oldest supported Ubuntu LTS, because [AppImageHub](https://appimage.github.io) only lists an AppImage that starts there with stock packages (its test runs it offline under Xvfb on that runner). `scripts/lib/linux_desktop.sh` records that floor (glibc 2.35, `GLIBCXX_3.4.30`) and what the host provides: GTK 3 and its closure, libcurl (a bundled copy would carry Debian's CA path) and libpulse. `bundle_linux_deps.sh` copies only the libraries listed there (today libnotify and libsecret), with their Debian copyright notices, and refuses anything else a new plugin links until it is reviewed. `lint_appdir.sh` fails the release on any ELF past the floor or with an unresolvable library. `natives.yml` and the `e2e` job run on the same runner, and the natives cache key carries the runner image, so a release never restores natives linked against a newer glibc. Media playback uses the system's libmpv, which a stock desktop lacks, so without it the desktop starts with playback hidden rather than failing to boot.

## Encrypted client resources

First-party desktop, web and phone sessions use the shared signed-identity Noise
protocol for RPC, terminal traffic and streamed resources. Publish matching
client, server and relay protocol revisions. The desktop embeds its server;
standalone server and relay images are released alongside the client bundles.

Web bundles include the canonical `cc_resource_bridge.js`,
`cc_resource_worker.js` and `cc_resource_ws_shim.js` from `web/`.
`scripts/build_web.sh`, hosted deployment workflows, the CI web builds and the
release `containers` job stage these assets automatically. For a manual build,
run the staging command from the repository root after compilation:

```bash
node tool/stage_resource_assets.mjs build/web
node tool/stage_resource_assets.mjs apps/cc_remote/build/web
```

WebAssembly builds use `--enable-wasm-deferred-loading` with `--wasm`.
This keeps the existing deferred syntax-grammar packs in separate modules,
while Flutter generates their loader URLs and integrity hashes. The same
24 MiB per-asset budget applies to the main module and every deferred module.

The trusted browser editor runs on the app origin. Its Service Worker carries
editor HTTP/WebSockets through the encrypted session to the server-owned
code-server backend. Serve web clients over HTTPS or secure loopback, retain
the shipped CSP/COEP headers, and revalidate the resource entry scripts.
The Cloudflare and nginx configurations provide those headers and cache rules.

The `browser-resources` CI job is required by the `build` gate and exercises
capability routing, editor lifetime, worker rebind and streaming behavior:

```bash
node --test --test-concurrency=2 tool/resource_worker.test.mjs tool/resource_bridge.test.mjs
```

Before publishing, exercise pairing, terminal input/output, a resource transfer,
and an editor save against the packaged server. Verify that sensitive public
HTTP requests return `426` while authenticated encrypted transfers succeed.

## First-run trust

macOS DMGs are signed, notarized and stapled. Windows installers are unsigned unless the optional Authenticode secrets are supplied; SmartScreen users may need **More info → Run anyway**. For Linux:

```bash
chmod +x Control-Center-<v>-x86_64.AppImage
./Control-Center-<v>-x86_64.AppImage
```

## Verify a download

Check `SHA256SUMS.txt`. Each binary also has keyless provenance tied to this repository, commit and workflow run:

```bash
gh attestation verify Control-Center-<v>-arm64.dmg --repo SamuelAlev/control-center
```

Use `--repo`, not `--owner`, which accepts attestations from other repositories under the same account.

## In-app updates

Updates ask for confirmation and release notes; checks run after startup, every 24 hours and on demand. A prompt is deferred during meeting recording. Draft feeds cannot update clients.

- **macOS:** Sparkle 2 replaces the entire `.app` (including embedded `cc_server` and natives). `appcast.xml` DMG enclosures use `sparkle:edSignature`. Stable feed items **must be untagged**: the bundled plugin does not opt in to `<sparkle:channel>stable</sparkle:channel>`.
- **Windows:** WinSparkle launches the Inno installer silently (`/SILENT /SP-`), not the portable zip. WinSparkle 0.8.x cannot pick an appcast item by architecture, so each architecture has its own feed: `appcast-windows.xml` names the `-x64-setup.exe` and `appcast-windows-arm64.xml` the `-arm64-setup.exe`, and the app reads the one matching its process ABI. Both use `sparkle:dsaSignature`. Their `sparkle:version` is `<version>+<build>`, the exe's `FLUTTER_VERSION` resource: a bare `<version>` would compare as newer than the installed `<version>+<build>` and re-offer the same release on every launch. The embedded server updates with the app.
- **Linux:** check opens the latest release page; no automatic install. The AppImage embeds `gh-releases-zsync` update information, so AppImageUpdate and appimaged update it in place from the latest release's `.zsync`, downloading only the changed blocks.
- **Standalone `cc_server`:** never auto-updates. `cc_server update` checks, downloads, SHA256/SLSA-verifies and stages; `--apply` swaps the tree with a one-deep `.bak`. It rejects downgrades without `--allow-downgrade`, refuses when `CC_EMBEDDED`, and on Windows parks the running executable as `.old` before overlaying the verified tree. Docker users pull a new image.
- **Hosted web and `cc_remote`:** `/deploy.json` prompts a consent-driven refresh. Do not rename it `version.json`: `fvm flutter build web` generates that file itself.

### Testing the updater locally (no release needed)

For controller/menu/About behavior, run the app with `--dart-define=CC_FAKE_UPDATE=available` (also `none` or `error`). This does not exercise Sparkle's own prompt. For the real macOS download/verify/install flow:

```bash
fvm dart run tool/fake_update_server.dart
# in another terminal:
fvm flutter run -d macos --dart-define=CC_APPCAST_URL=http://127.0.0.1:8642/appcast.xml
```

The harness creates a signed fake appcast and patches a throwaway public key into the **built** bundle only. Its private key lives in `.dart_tool/sparkle-dev/`; the committed plist is untouched. The installed app reports version `999.0.0` so the loop ends. For web, edit `gitSha` in **`build/web/deploy.json`** and serve that build directory; editing committed `web/deploy.json` cannot affect the served build.

### One-time setup (updater signing keys)

Both signing secrets are already configured. Repeat on forks or rotation; generate both keypairs on macOS. Back up both private keys: installed clients reject future updates signed by a different key. The Ed25519 seed can be re-exported from the keychain; a GitHub secret cannot be read back, so keep the DSA private key separately.

```bash
# Sparkle's tools arrive with its Swift package: build the macOS app once first
# (they land in build/macos/SourcePackages/artifacts/sparkle/Sparkle/bin).
fvm dart run auto_updater:generate_keys            # prints SUPublicEDKey; stores seed in login keychain
fvm dart run auto_updater:generate_keys -x key.txt # exports private seed
gh secret set SPARKLE_ED25519_KEY < key.txt
```

Put the printed public key in `macos/Runner/Info.plist` (`SUPublicEDKey`). `gen_appcast.sh` accepts Sparkle's 32/64/96-byte export forms; do not hand-trim. The second keypair is for WinSparkle:

```bash
openssl dsaparam 4096 > dsaparam.pem
openssl gendsa -out dsa_priv.pem dsaparam.pem && rm dsaparam.pem
openssl dsa -in dsa_priv.pem -pubout -out dsa_pub.pem
gh secret set SPARKLE_DSA_PRIVATE_KEY < dsa_priv.pem
```

Commit **only** public `dsa_pub.pem` at the repo root (`windows/runner/Runner.rc` embeds it). Never commit `dsa_priv.pem`. `gen_appcast.sh` compares both secret-derived public keys against the committed keys and fails the release if either secret is missing or mismatched. After changing it, run `fvm flutter test --concurrency=1 test/tooling/appcast_generation_test.dart` (requires Python `cryptography`; otherwise that test skips).

### If the in-app updater says there is no update

Inspect the **published** `releases/latest/download/appcast.xml`, not just the version: macOS stable items must be untagged. A prior tagged feed was filtered by Sparkle; fix only the feed asset on the published release or publish a corrected release. If an item is present but verification fails, check `SUPublicEDKey` against `SPARKLE_ED25519_KEY` and root `dsa_pub.pem` against `SPARKLE_DSA_PRIVATE_KEY`; follow the setup above. Signing/key mismatch fails closed.

## Hardening built into the pipeline

Workflow default `permissions: {}`; each job grants only what it needs. Third-party actions are SHA-pinned, `gh` creates the release, and assets carry SHA256 checksums and OIDC SLSA build provenance. `step-security/harden-runner` must run **before checkout**, inline in each job: `egress-policy: block` for Linux `prepare`, `build-linux`, `release`; `audit` for macOS, Windows and containers (the latter has non-enumerable Docker Hub/GHCR CDN hosts). Do not move harden-runner into `setup-flutter`: a local action requires checkout first.

[`renovate.json`](renovate.json) is the sole dependency update tool. Its built-in managers cover actions, pub, Cargo, `/docs` npm and Docker; custom managers cover pinned native sources/archives in `scripts/lib/native_pins.env`, code-server, WebDriverAgent, vendored fonts/flutter_pty, the `.fvmrc` Flutter commit, smolvm images and signaling-server SDK. Keep native git ref `# vX.Y.Z` comments for tag comparisons. Group tree-sitter runtime with grammars and sherpa-onnx with `sherpa-onnx-sys`; preserve checksum pins and intentional freezes (LAME 3.100, Manrope 4.505, Sarabun 1.000, Rubik 2.300). Enable the Renovate GitHub App; monthly updates do not delay security advisories. `test/tooling/native_pins_test.dart` checks pin-manager coverage.

## Code signing

macOS Developer ID signing and notarization are **required**; missing secrets fail packaging rather than shipping unsigned. Set:

| Secret | Value |
| --- | --- |
| `MACOS_CERTIFICATE` | base64 password-protected **Developer ID Application** `.p12`, including private key |
| `MACOS_CERTIFICATE_PWD` | `.p12` password |
| `APPLE_ID` | Apple ID email for notarization |
| `APPLE_TEAM_ID` | 10-character developer Team ID |
| `APPLE_APP_PASSWORD` | Apple app-specific password for `notarytool` |

```bash
base64 -i DeveloperID.p12 | gh secret set MACOS_CERTIFICATE
gh secret set MACOS_CERTIFICATE_PWD
gh secret set APPLE_ID
gh secret set APPLE_TEAM_ID
gh secret set APPLE_APP_PASSWORD
```

The app's data-protection keychain access group `<TeamID>.com.alev.control-center` is hardcoded with the Team ID only in `macos/Runner/Release.entitlements` (`keychain-access-groups`); `DebugProfile.entitlements` derives it from `$(AppIdentifierPrefix)`.

### Profile-gated entitlements

`keychain-access-groups` and `com.apple.developer.usernotifications.time-sensitive` (which lets agent approval notifications break through a Focus) are granted only by a provisioning profile. A profile that lacks one still signs and notarizes, but macOS kills the shipped app at launch. `macos_package.sh` therefore checks every `com.apple.developer.*` and `keychain-access-groups` key in `Release.entitlements` against the embedded profile and stops if one is missing.

To add a profile-gated entitlement, or to set up the time-sensitive one the first time:

1. At developer.apple.com, open Certificates, Identifiers & Profiles → Identifiers → `com.alev.control-center`. Tick the capability (**Time Sensitive Notifications**), save, and confirm when the portal warns that existing profiles become invalid.
2. Under Profiles, open the **Developer ID** profile for that App ID, choose Edit → Save to regenerate it, and download it. Check it with `security cms -D -i <file>.provisionprofile | plutil -extract Entitlements xml1 -o - -`: the new key must be listed.
3. Update the CI secret: `base64 -i <file>.provisionprofile | gh secret set MACOS_PROVISIONING_PROFILE_BASE64`. For a local package run, point `MACOS_PROVISIONING_PROFILE` at the file instead.
4. Rebuild the local development profile once, as in [local development signing](#local-development-signing-macos): `fvm flutter build macos --config-only`, then the `xcodebuild … -allowProvisioningUpdates build` command. Until then, Debug builds fail to sign with "Provisioning profile … doesn't include the … entitlement".
5. Before tagging a release, run a package build. The entitlement check fails early if step 3 was missed.

Do steps 1–3 before releasing any commit that adds the key to `Release.entitlements`.

### What Xcode signs and what it does not

`fvm flutter build macos --release` leaves an ad-hoc signed app **without entitlements**. `scripts/release/macos_package.sh` replaces that signature inside-out with Developer ID, adds the provisioning profile and `Runner/Release.entitlements`, then notarizes and staples. Runner Release must keep `CODE_SIGN_IDENTITY[sdk=macosx*] = "-"`, `CODE_SIGN_STYLE = Manual` and **no** `CODE_SIGN_ENTITLEMENTS`. Xcode Developer signing demands an unavailable CI development profile; adding the restricted keychain entitlement also demands a profile even with manual signing. Do not use `--skip-sign` to produce an unsigned arm64 binary (it cannot execute). Debug/Profile retain automatic signing and debug entitlements; `test/tooling/macos_signing_test.dart` guards this split.

The desktop packager also re-signs the embedded media executables (`ffmpeg`, `ffprobe`, `cc_pdf_render`, `cc_svg_render`), `libpdfium.dylib` and the code mode runner (`bin/codemode/cc_codemode`, no entitlements) with Developer ID and hardened runtime before sealing the app. Keep its media signing list in sync with the staged payload. The pre-notarization sweep rejects any embedded Mach-O left ad-hoc signed or without hardened runtime; extend the signing pass rather than relaxing that check.

### The standalone server archive signs itself separately

`cc_server_package.sh` signs/notarizes the archive independently after the app packager leaves the Developer ID keychain available. Sign **every Mach-O** under dist, including vendored code-server's Node binaries and `.node` addons; its executables need `scripts/release/entitlements/code_server.entitlements` for V8 executable memory under hardened runtime. Check every file before submission. `notarytool submit --wait` can exit 0 with `status: Invalid`: both packagers must explicitly require `status: Accepted` and dump `notarytool log` otherwise. An archive cannot be stapled; its ticket is checked online on first launch.

### Local development signing (macOS)

Only macOS client device-pairing keys need Apple-team signing (a free Apple ID works) to persist in the data-protection keychain. Without it the app starts but secure client pairing storage is unavailable; forge credentials live on the server. Add your Apple ID in Xcode → Settings → Accounts, then:

```bash
bash macos/scripts/create_local_signing_cert.sh
fvm flutter build macos --config-only
xcodebuild -workspace macos/Runner.xcworkspace -scheme Runner \
  -configuration Debug -allowProvisioningUpdates build
fvm flutter run -d macos
```

The script writes git-ignored `Signing.local.xcconfig` for automatic signing. Xcode must create the Keychain Sharing development profile once with `-allowProvisioningUpdates`; `fvm flutter run` does not pass it. Windows/Linux local runs do not need signing.

**Windows Authenticode (optional):** `WINDOWS_CERT` (base64 `.pfx`) and `WINDOWS_CERT_PWD` sign the installer. Otherwise it ships unsigned and SmartScreen warns.

## Provider credentials

Release builds carry no provider credentials: no Google client, Klipy key or GitHub App id is compiled into any binary. Each lane (GitHub, Google Calendar, Linear, Slack, Klipy) comes from Control Center Connect (hosted or self-hosted) or from the operator's own app, configured in the server's Settings or its `.env` (`GOOGLE_OAUTH_CLIENT_ID` + `GOOGLE_OAUTH_CLIENT_SECRET`, `KLIPY_APP_KEY`, the GitHub App fields). A build needs no credential secrets. The only Connect material compiled in is the public `hostedConfigRootKeys` (see [Signing `/v1/config`](#signing-v1config)).

Every build job proves it: `scripts/release/check_no_bundled_secrets.sh` scans the finished desktop bundles, the standalone `cc_server`/`cc_demo_server` bundles and both web builds for the full shape of a GitHub token or App client id, a Google client id, secret or API key, a Slack or Linear token, and the removed `CC_BUILTIN_*`/`builtin*Credential` plumbing, and fails the release on a match. It matches shapes, not prefixes, so the redaction regexes compiled into the server do not trip it. Each job runs `--self-test` first, which plants one synthetic credential of each kind and fails if any goes unnoticed. Run it locally on any build output: `bash scripts/release/check_no_bundled_secrets.sh apps/cc_server/build/cli`.

## Control Center Connect

[`apps/cc_connect`](apps/cc_connect/README.md) ships only as a container image. Releasing it has three parts: the image (every release), the hosted deploy, and the offline-signed `/v1/config` the hosted deploy serves.

### The image

The `containers` job builds `apps/cc_connect/Dockerfile` with the shared contract as a named build context and pushes `ghcr.io/<owner>/cc-connect:<version>` and `:latest`, then attests it with `actions/attest-build-provenance` like the other images (buildx provenance is off). To reproduce it locally from the repository root:

```bash
docker buildx build --build-context core=packages/cc_connect_core \
  -t cc-connect apps/cc_connect
```

The Dockerfile is a standalone build: it synthesizes minimal pubspecs for `cc_connect_core` and `cc_connect` instead of resolving the whole workspace, and resolves them with `dart pub get --enforce-lockfile` against `apps/cc_connect/docker/pubspec.lock`. That lockfile pins every package, transitive ones included, to the version and content hash in the root `pubspec.lock`; `apps/cc_connect/test/docker_test.dart` fails when the two, or the Dockerfile's own pins, disagree. When Renovate bumps one of these packages, regenerate the lockfile from the Dockerfile's layout (copy `packages/cc_connect_core/lib` and `apps/cc_connect/{lib,bin}` into a scratch tree at the same relative paths, write the two synthesized pubspecs, run `fvm dart pub get` in its `apps/cc_connect`, and copy the `pubspec.lock` back). Both base images are pinned by digest: the builder's `dart:<sdk>-sdk` tag must match the SDK of `apps/cc_connect/pubspec.yaml`, and the runtime is `debian:trixie-slim`. Update a digest with `docker buildx imagetools inspect <image:tag>`. The runtime adds only CA certificates, runs as uid 10001 with `/data` as a 0700 volume, exposes 8790, health-checks `/healthz` with `cc-connect --healthcheck`, and also carries `cc-connect-config`. The image does not stamp a version; set `CONNECT_VERSION` and `CONNECT_IMAGE_DIGEST` at deploy so `/v1/version` reports them.

Before publishing, run its tests (`cd apps/cc_connect && fvm dart test --concurrency=2`) and the tests of `packages/cc_connect_core` (`cd packages/cc_connect_core && fvm dart test --concurrency=2`), which include its purity check.

### Hosted deploy

There is no deploy workflow; the hosted Connect at `https://connect.usectrl.dev` runs as one container with one replica, deployed by hand from a released, attested tag. Its host has no GCP metadata server, so it runs the local seal keyring, file bindings on a volume and an inline signed config; the variables it needs, and what it lacks compared with the GCP design, are in the README's [hosted operation](apps/cc_connect/README.md#hosted-operation) section.

1. Verify the image: `gh attestation verify oci://ghcr.io/<owner>/cc-connect:<version> --owner <owner>`. Deploy by digest, not by tag.
2. Set the service's image to `ghcr.io/<owner>/cc-connect@<digest>` with `CONNECT_VERSION=<version>` and `CONNECT_IMAGE_DIGEST=<digest>`. Check that the other variables the README lists are set, `CONNECT_TRUST_PROXY`, `CONNECT_LOG_HMAC_KEY` and `CONNECT_SENTRY_DSN` included, and `CONNECT_LOG_PUSH_URL` with `CONNECT_LOG_PUSH_AUTHORIZATION` when a log store keeps the trail. The data volume now also holds `sightings.txt`: keep it across deploys, or every server's next sign-in is reported as its first. The host mounts no secret files: every secret, the GitHub App private key (`CONNECT_GITHUB_APP_PRIVATE_KEY`) and the seal keyring included, is a sealed variable, and the signed config is `CONNECT_SIGNED_CONFIG`. The private key may be the PEM, the PEM on one line with `\n` escapes, or the PEM base64-encoded. The healthcheck path is `/readyz`.
3. Check `GET /readyz` and `GET /v1/version` on the public URL, then run `cc_server connect status` against a test server in hosted mode: `Health: ok` and every expected lane on `connect`.
4. Read the boot log. `config.trust_proxy_unset` means `CONNECT_TRUST_PROXY` is wrong for the host's proxy and every client shares one budget: fix it before taking traffic. `config.open_to_any_install` (error) means `CONNECT_ALLOWED_INSTALLS=*` is served under a config that verifies only under an operator key; it is expected until a release carries `hostedConfigRootKeys`, and is acknowledged, not ignored. `CONNECT_GITHUB_REVIEW_BOT_INSTALLS` lists only Control Center's own servers, if any: every install on it may publish pull request reviews as the shared bot. With `CONNECT_STATE=redis`, Redis must report `maxmemory_policy:noeviction`: boot refuses anything else, and `/readyz` answers 503 (with `readyz.eviction_policy` at error, once per change) if the policy changes later.

A config error exits 78 and the old revision keeps serving. `checkSignedConfigMatches` refuses to start when the signed config's lanes disagree with the credentials the service was given, so change the two together.

### Signing `/v1/config`

Servers trust the hosted configuration only when it verifies against `hostedConfigRootKeys` (`packages/cc_connect_core/lib/src/connect_config.dart`) and its epoch is not lower than one they have already seen. With that list empty, every server refuses hosted mode (`hosted_unprovisioned`); a new key reaches servers only in a release. Keep the seed with the other release signing keys, offline.

One-time setup, on the offline signing machine:

```bash
cd apps/cc_connect
fvm dart run cc_connect:config_tool keygen --out connect-config.seed
```

`keygen` writes the seed with mode 0600, refuses to overwrite, and prints the base64url public key. Add that key to `hostedConfigRootKeys` and ship it in a release; the deployed service also accepts it through `CONNECT_CONFIG_PUBLIC_KEYS`.

Each configuration change:

1. Write `payload.json` with the next `epoch` and the lanes the service serves. `protocol` and `issued_at` are filled in when absent. A `slack` block (`app_id`, `client_id` and the same two generation fields) is added the same way when the service serves Slack:

   ```json
   {
     "epoch": 7,
     "github": { "app_id": 123456, "app_slug": "control-center", "client_id": "Iv23…", "min_seal_generation": 1, "accepts_new_authorizations": true },
     "google": { "client_id": "….apps.googleusercontent.com", "min_seal_generation": 1, "accepts_new_authorizations": true },
     "linear": { "client_id": "…", "min_seal_generation": 1, "accepts_new_authorizations": true },
     "klipy": { "mode": "proxy" }
   }
   ```

2. Sign and check it:

   ```bash
   fvm dart run cc_connect:config_tool sign --seed connect-config.seed \
     --payload payload.json --out signed.json
   fvm dart run cc_connect:config_tool verify --key <public key> signed.json
   ```

3. Where the config is inline, set `CONNECT_SIGNED_CONFIG` to the contents of `signed.json` and redeploy: the inline value is read at boot only. Where the config is a mounted `CONNECT_SIGNED_CONFIG_FILE` instead, replace the file; the service re-reads it within 30 seconds and ignores a file whose epoch is lower than the one it serves.

Raise the epoch for every change. Replacing an app, or recovering from an incident, also raises `min_seal_generation` so affected sign-ins start over; stopping new sign-ins sets `accepts_new_authorizations: false`. Servers remember the highest epoch they have seen, so a signed file can never be rolled back once published. The incident procedure is in the README's runbook.

## Crash symbols and source maps

Desktop release builds report to Sentry organization `use-ctrl`, project
`control-center-app`, using the DSN in
`lib/core/observability/sentry_bootstrap.dart`. Debug/profile builds and users
who disable diagnostics do not initialize Sentry.

`scripts/release/sentry_upload.sh` uses the checksum-pinned official `sentry-cli`
from `scripts/lib/native_pins.env`. Desktop release jobs invoke it after the
Flutter build and before packaging. It derives the release identity from the
built artifact, uploads native debug files, and accepts `--split-debug-info`
for Dart symbol files. Source-bundle uploads are not enabled.

The repository's `SENTRY_AUTH_TOKEN` Actions secret must authorize uploads to
organization `use-ctrl`, project `control-center-app` (the uploader defaults).
Pass the token through the environment, never command-line arguments or
committed files. CI explicitly allows missing credentials: it emits a warning
and uploads nothing. With a token configured, an upload failure fails the build.
Direct script invocations require credentials unless
`--allow-missing-credentials` is supplied.

Web source maps are supported by `--platform web --web-dir build/web`; this
injects matching debug IDs into JavaScript/maps before uploading. The current
web entrypoints do not initialize Sentry, so web uploads are not enabled in CI.

## Third-party licenses

Every artifact must carry `LICENSE` and generated `THIRD-PARTY-LICENSES.txt`: macOS under `.app/Contents/Resources/` **before signing**, Linux at bundle root, Windows beside executable, standalone archives at root. [`scripts/lib/third_party.sh`](scripts/lib/third_party.sh) defines components; [`third_party/licenses/`](third_party/licenses/) holds checked-in texts; `scripts/release/gen_third_party_licenses.sh` assembles notices without network access.

`desktop` and `server` in that table are artifacts, not native-build roles: desktop embeds server natives. Only standalone archives vendor code-server. **Statically linked libmp3lame is LGPL-2.1**; the notice identifies pinned source/checksum/shim/build script so recipients can relink under section 6. If that ceases to be possible, link it dynamically. Bundled fonts (Manrope, Fira Code, Phosphor) need matching license texts when changed. Flutter engine `NOTICES` covers Dart/Flutter dependencies; shipped text is the third-party notice channel. `test/tooling/third_party_licenses_test.dart` guards matrix coverage and LGPL inclusion.

The codec-rich FFmpeg prebuilts are **GPL-3.0-or-later separate command-line programs**, not LGPL-only builds. `media/ffmpeg-SOURCE.txt` records the selected archives, FFmpeg source and publisher recipe references; zlib remains statically linked inside those binaries. **Public-release prerequisite:** the selected publishers' executable archives do not supply a complete corresponding-source and transitive dependency-notice bundle. Recording provenance and shipping the GPL text does not resolve that redistribution requirement. Obtain and review the matching complete source/notices before distributing these artifacts; do not describe the current package as having completed that review. PDFium's dependency notices and every locked SVG crate's shipped license/notice files are retained under `media/pdfium-licenses/` and `media/svg-licenses/`; the SVG font licenses travel with the fonts.

The code mode runner statically links QuickJS-NG, rquickjs and the Rust crates its `Cargo.lock` compiles in; each has a `server` row in `third_party.sh` (dual-licensed crates taken under MIT, seccompiler under BSD-3-Clause) with its text under `third_party/licenses/`. `native_pins_test.dart` fails when a crate in that `Cargo.lock` has no row or a different version, so bump the rows with the lockfile.

## Scripts

The workflow delegates to locally runnable scripts. Keep **every** `scripts/release/*.sh` listed: `test/tooling/release_docs_test.dart` checks names. Header `Usage:` lines document their arguments.

| Script or library | Purpose |
| --- | --- |
| `scripts/lib/common.sh` | Common sourcing helpers |
| `scripts/lib/natives.sh` | Required-native matrix |
| `scripts/lib/native_pins.env` | Native source/archive pins and checksums |
| `scripts/lib/artifact_names.sh` | Exact artifact name set (`bash scripts/lib/artifact_names.sh 1.2.3`) |
| `scripts/lib/linux_desktop.sh` | Linux desktop host floor: glibc/libstdc++ maxima, host-provided and bundled libraries |
| `scripts/lib/third_party.sh` | Licensed-component table |
| `scripts/natives/lib/natives_common.sh` | macOS/Linux native build helpers |
| `scripts/natives/build_natives.sh`, `scripts/natives/build_inference.sh` | Native builds; pinned sherpa-onnx link/ABI verification |
| `scripts/natives/build_media.sh`, `scripts/lib/media.sh` | Pinned prebuilt FFmpeg/PDFium, PDF/SVG wrappers, fonts, notices and relocated media-bundle verification |
| `scripts/natives/build_codemode.sh`, `scripts/lib/codemode.sh` | Code mode runner build and self-test; `bin/codemode/` staging and verification (architecture, linkage, pinned engine, lockdown self-test) |
| `scripts/release/windows_natives.sh` | Windows MSVC DLL builds |
| `scripts/release/dry_run.sh` | Full local pipeline for one platform |
| `scripts/release/verify_natives.sh` | Required-native bundle check |
| `scripts/release/check_no_bundled_secrets.sh` | Fails when a release artifact carries a credential (`--self-test` proves the scanner) |
| `scripts/release/sentry_upload.sh` | Pinned Sentry CLI uploads for native debug files and web source maps |
| `scripts/release/fetch_code_server.sh` | Fetch pinned code-server |
| `scripts/release/macos_package.sh`, `scripts/release/linux_package.sh`, `scripts/release/windows_package.sh` | Desktop staging, validation and packaging |
| `scripts/release/bundle_linux_deps.sh`, `scripts/release/appimage_excludelist` | Copy the reviewed libraries a stock Linux desktop may lack, fix plugin RUNPATHs, append their licenses |
| `scripts/release/lint_appdir.sh` | AppImageHub's checks on the AppDir before `appimagetool`: layout, desktop entry, AppStream, ABI floor, library closure |
| `scripts/release/cc_server_package.sh`, `scripts/release/cc_demo_server_package.sh` | Standalone server/demo archives |
| `scripts/release/gen_third_party_licenses.sh` | Offline license notices |
| `scripts/release/gen_appcast.sh` | Sign the updater feeds (macOS, Windows x64, Windows ARM64), checking committed public keys |
| `scripts/release/gen_release_notes.py` | GitHub Release body from the version's blog post: logo header, title, lead and sections, with the install text folded below. Refuses a version without a post |
| `scripts/release/make_release.sh` | Assemble/check assets and create draft |
| `tool/gen_build_info.dart`, `tool/gen_deploy_manifest.dart` | Shared build identity and hosted `/deploy.json` |
| `scripts/build_web.sh`, `scripts/run_desktop.sh` | Local web build and embedded-server desktop launch |

## Local dry run

`scripts/release/dry_run.sh` executes CI's order: build/stage natives → stamp build identity → `fvm flutter build` → package desktop and server → compare against `scripts/lib/artifact_names.sh`. Use the script, not a hand-copied partial recipe:

```bash
bash scripts/release/dry_run.sh --os macos --version 1.2.3
bash scripts/release/dry_run.sh --os macos --version 1.2.3 --skip-natives # reuse build/natives
bash scripts/release/dry_run.sh --os macos --version 1.2.3 --skip-sign    # local only
```

`--skip-sign` disables signing/notarization **only outside** `GITHUB_ACTIONS`; unsigned arm64 binaries cannot execute. To sign locally, export `MACOS_CERTIFICATE` (base64 `.p12`), `MACOS_CERTIFICATE_PWD`, `APPLE_ID`, `APPLE_TEAM_ID` and `APPLE_APP_PASSWORD` first. Windows dry runs require Git Bash, cargo/cmake/clang and an MSVC dev environment on `PATH`; `--os windows --arch arm64` builds the ARM64 package and needs an ARM64 host, an ARM64 MSVC environment and `clang-cl`; vcpkg supplies `libmp3lame` unless `LAME_PREFIX` is set. If Inno Setup is unavailable, `SKIP_INSTALLER=1` still validates staging and creates the portable zip.
