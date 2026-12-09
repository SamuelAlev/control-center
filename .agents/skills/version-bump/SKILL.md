---
name: version-bump
description: Prepare a Control Center version bump or release. Use when asked to bump the version, prepare the next release, update release metadata, or provide release Git commands. Synchronize the app and shared build identity, update both web deployment defaults, and always add the release notes as a docs blog post.
user-invocable: true
argument-hint: "[version]"
---

# Bump the version

Run commands from the repository root. Read `RELEASING.md` first; it owns packaging, signing, release gates and publication requirements.

## Choose the version

- Inspect the root `pubspec.yaml`, the latest release tags, published GitHub releases and commits since the last release. Preserve unrelated working-tree changes.
- Use the requested version. If none was specified, follow the existing release sequence and state the choice. Check local and remote tags before choosing an unused version; never overwrite a tag or release.
- Inspect the previous version-bump commit for conventions. Workspace package versions are independent; do not bump every `pubspec.yaml`.

## Update metadata

Keep these four committed values aligned:

| File | Update |
| --- | --- |
| `pubspec.yaml` | `version: X.Y.Z+<build>`; retain the existing build suffix unless a new one was requested |
| `packages/cc_domain/lib/src/build_info.dart` | `BuildInfo.buildVersion`, without the build suffix |
| `web/deploy.json` | `version`, without the build suffix |
| `apps/cc_remote/web/deploy.json` | `version`, without the build suffix |

Keep `BuildInfo.buildGitSha` and both manifest `gitSha` values as `dev`. Keep `BuildInfo.buildTime` and both manifest `builtAt` values empty. Do not run the stamping tools against tracked files: CI stamps the actual commit and timestamp when building.

Comments must describe invariants, not repeat the current release number. A routine bump should not require editing `tool/gen_build_info.dart` or explanatory comments.

## Write the release notes

**A version bump is incomplete without its release post, `docs/src/content/blog/v<x>-<y>-<z>.mdx`.**

- Read the newest existing release post for the shape. The file is named after the version with dots as dashes (`v0-0-17.mdx`): the update dialog links to `/blog/v0-0-17/`, the GitHub Release body is generated from it (`scripts/release/gen_release_notes.py`), and the release job refuses a release without that file.
- Frontmatter: `title` (a short headline), `description` (a factual lead paragraph), `date` (the intended release date, `YYYY-MM-DD`), `version` (with its `v` prefix) and `tag` (for example `Patch release`).
- Body: consumer-visible changes as list items under `## New`, `## Improved` and `## Fixed`, one line per item, with `**bold**` for the lead-in and backticks for code. Base claims on the commit range and implementation, not commit titles alone. Mention removed behavior when users need to know about it.
- `## Platform notes` is an optional closing paragraph; reserve it for platform information.
- The app's What's new dialog shows exactly those four sections, read from `/blog/releases.md` (`docs/src/data/blog.ts`). Other headings, paragraphs or images in the post do not appear in that dialog.
- The GitHub Release shows the post under the logo: `title` as its headline, `description` as its lead, then the body. A site component on a line of its own (`<PipelineViz />`) and `import` lines are dropped; a component spread over several lines, or an image that is not an absolute URL, fails the release job, so keep those out of release posts. Site-relative links are made absolute, and `@name` or `#12` outside backticks is kept from becoming a mention or an issue link. Preview it with `python3 scripts/release/gen_release_notes.py <version> --ref "$(git rev-parse HEAD)"`.
- Preserve historical posts. The blog index, RSS feed and the other machine-readable copies all read the same files; do not hardcode a new version or month into a renderer.

## Verify and hand off

- Use `fvm` for all Dart/Flutter commands. Analyze changed Dart sources and run the relevant existing version-comparison, deployment-manifest and release-tooling tests with `--concurrency=1` for root Flutter tests. Never run test suites in parallel. Report skipped checks and missing prerequisites explicitly.
- Smoke-run the build-identity and deployment-manifest generators in a temporary directory. Check both the pubspec-derived version and the explicit release override, and ensure the generated manifest agrees with the generated identity. Leave tracked defaults unstamped.
- Preview the docs blog. Check the new entry on `/blog/`, its post page and RSS item, and verify desktop and phone layouts. Do not launch the Flutter app; the user owns `fvm flutter run`.
- Report any unresolved release gates from `RELEASING.md`, CI or packaging. Resolve public-distribution prerequisites before triggering the release workflow: it pushes GHCR images even while the GitHub Release stays a draft. Local metadata checks do not prove signed multi-platform artifacts are ready to publish.
- Give exact Git commands using explicit changed paths: stage, commit, push the branch, then create and push the release tag after CI passes. Tag pushes trigger a draft GitHub Release; review builds, checksums, attestations, signing and required manual scenarios before publishing.
- Do not commit, tag, push or publish unless the user explicitly asked you to execute those actions. Never suggest `git add .` when unrelated files are present.
