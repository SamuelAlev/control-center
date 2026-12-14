# dependency-cruiser (Dart)

Validates the import graph of a Dart or Flutter project against rules you
declare. It reads the configuration format of
[dependency-cruiser](https://github.com/sverweij/dependency-cruiser), the
JavaScript tool, and applies it to Dart: `import`, `export` and `part`
directives, `package:` URIs, pub workspaces and conditional imports.

It is one Rust binary with one dependency (`regex`). It needs no Dart SDK and
no `pub get`: packages are found through their `pubspec.yaml`.

In this repository:

```bash
scripts/dependency_cruiser.sh        # the check CI runs
scripts/dependency_cruiser.sh --help
```

The rules are in `.dependency-cruiser.json` at the repository root.

## How it reads a project

- **Files.** Every `.dart` file under the folders you name (the current folder
  by default). Symbolic links and dot-folders are never entered. A file outside
  those folders that a cruised file imports is read too.
- **Packages.** Every folder with a `pubspec.yaml` is a package, named by its
  `name:`. The `workspace:` list of the base pubspec is honoured.
- **Paths.** A dependency on a file inside the cruised tree is the path of that
  file relative to the base folder, with forward slashes, however the import is
  written. `package:shop/ui/page.dart` and `../ui/page.dart` are both
  `lib/ui/page.dart`. In a workspace, `package:domain/order.dart` is
  `packages/domain/lib/order.dart`.
- **Everything else is its URI.** `dart:io`, `package:http/http.dart`. Write
  rules against those strings: `"^dart:(io|ffi)$"`, `"^package:drift/"`.
- **Only the head of each file is read.** Directives come before the first
  declaration, so the scanner stops there.

## Configuration

`.dependency-cruiser.json` (or `.jsonc`) in the folder you run from. It is JSON
with `//` and `/* */` comments and trailing commas. JavaScript configurations
are not read.

```jsonc
{
  "extends": "./rules/base.json",
  "forbidden": [
    {
      "name": "ui-no-data",
      "severity": "error",
      "comment": "Presentation goes through a repository.",
      "from": { "path": "^lib/ui/" },
      "to": { "path": "^lib/data/" }
    }
  ],
  "allowed": [],
  "allowedSeverity": "warn",
  "required": [],
  "options": { "exclude": ["(^|/)build/"] }
}
```

The sections, `extends` merging, severities (`error`, `warn`, `info`,
`ignore`), regular expressions instead of globs, arrays of patterns and group
matching (`$1` in `to` refers to a group `from.path` captured) work as the
upstream [rules reference](https://github.com/sverweij/dependency-cruiser/blob/main/doc/rules-reference.md)
describes.

Reading is strict: an unknown key or an unsupported condition is an error, not
a silently wider rule.

### Conditions

| Where | Condition | Meaning |
| --- | --- | --- |
| `from`, `to`, `module` | `path`, `pathNot` | Regular expression, or an array of them, on the path. |
| `from` | `orphan` | The module has no dependencies and no dependents. |
| `to` | `dependencyTypes`, `dependencyTypesNot` | See the types below. |
| `to` | `couldNotResolve` | The target is not on disk. |
| `to` | `circular` | The dependency is part of a cycle. Narrow with `via` (some module of the cycle matches) and `viaOnly` (all do); both take `path` and `pathNot`. |
| `to` | `reachable` | `true`: `to` is reachable from `from`, directly or through other modules. `false`: modules matching `to` that nothing in `from` reaches. |
| `to` | `dynamic` | The import is `deferred as`. |
| `to` | `ancestor` | The target sits in a folder above the importing file. |
| `module` | `numberOfDependentsLessThan`, `numberOfDependentsMoreThan` | Counts the dependents matching `from`. |

A `required` rule takes `module` and `to`: every module matching `module` must
have a dependency matching `to` (`"reachable": true` accepts an indirect one).

### Dependency types

| Type | Meaning |
| --- | --- |
| `import`, `export`, `part` | The directive. |
| `deferred` | `import ... deferred as`. |
| `conditional` | The default or a branch of `import 'a' if (dart.library.x) 'b'`. |
| `core` | A `dart:` library. |
| `local` | A file of the same package. |
| `workspace` | A file of another package in the cruised tree. |
| `pub` | A package under `dependencies` (or `dependency_overrides`) of the importing package. |
| `pub-dev` | A package under `dev_dependencies` only. |
| `pub-no-pkg` | A package the importing package's pubspec does not list. |
| `unknown` | Could not be resolved. |

### Options

| Option | Meaning |
| --- | --- |
| `exclude` | Leave matching files and folders out, and drop dependencies on them. `{ "dynamic": true }` drops deferred imports. |
| `doNotFollow` | Keep matching files as targets but do not read them. Takes `path` and `dependencyTypes`. |
| `includeOnly` | Keep only matching modules. This drops `dart:` and pub targets unless the pattern admits them. |
| `baseDir` | Folder to cruise from, instead of the current one. |
| `baseline.mode` | `full`, `shrink-only` or `format` for `--baseline`. |
| `baseline.staleEntriesSeverity` | Severity of a known violation that no longer occurs. Default `warn`. |

### What differs from the JavaScript tool

Additions, all for Dart:

- **`platform` on a rule.** Only dependencies compiled on that platform count.
  A conditional import has one branch per platform: with `"platform": "web"` a
  `reachable` rule follows the branch a web build compiles. Platforms are named
  in `options.platforms`; the defaults are `web` (`dart.library.js_interop`,
  `js`, `js_util`, `html`, `web`) and `vm` (`dart.library.io`, `ffi`,
  `isolate`).
- **`options.vacuousRules`.** Severity of a rule whose `from.path` (or
  `module.path`) matches no module, checked per pattern of an array. Such a
  rule checks nothing, usually because its subject moved. Default `warn`.
- **A `reachable: true` chain stops at the first forbidden module.** What lies
  behind it is reached through it and is not reported separately.
- **`github` output type.** Workflow annotations on the importing line.

Not supported, and refused when present: `license`, `licenseNot`,
`exoticallyRequired`, `exoticRequire`, `preCompilationOnly`,
`moreThanOneDependencyType`, `moreUnstable`, `scope: "folder"`, and the graph
reporters (`dot`, `archi`, `mermaid` and the rest).

Regular expressions are those of the Rust `regex` crate: linear time, no
lookahead and no backreferences. Use `pathNot`, or a group in `from` with `$1`
in `to`.

## Known violations

```bash
dependency-cruiser --baseline              # write .dependency-cruiser-known-violations.json
dependency-cruiser --ignore-known          # report only what is not in it
dependency-cruiser --baseline --baseline-mode shrink-only   # drop fixed entries, add none
```

A violation is known by rule, `from` and `to`. With
`"baseline": { "staleEntriesSeverity": "error" }` a known violation that no
longer occurs fails the run, so the file can only shrink.

## Command line

`dependency-cruiser --help` lists the options. The exit code is the number of
violations of severity `error`, at most 255; a configuration or usage error
exits 2 with a message on stderr. `--init` writes a starter configuration,
`--info` lists types and platforms, `--stats` prints timings.

## Design notes

- Node paths are interned into one buffer and addressed by `u32`.
- A dependency is 8 bytes (target, flags, line), stored in compressed sparse
  rows. The Control Center graph (8,841 files, 61,376 dependencies) is 1.3 MB.
- Files are scanned on worker threads with a reused buffer; only the first
  8 KB is read unless the directives run past it.
- A rule's `from` is matched once per module and its `to` once per target, not
  once per dependency. Rules are evaluated in parallel. Cycles, dependents and
  orphans are computed only when a rule asks.

## Tests

```bash
cargo test --release --manifest-path packages/dependency-cruiser/Cargo.toml
```

The end-to-end tests write their Dart fixtures into a temporary folder. No
`.dart` file is checked in here, so the analyzer and this repository's own
cruise never see one.
