//! End-to-end tests: each builds a small Dart project in a temporary
//! directory and runs the binary over it. The fixtures are written from here
//! rather than checked in, so no analyzer or cruise of the host repository
//! ever sees them.

use std::path::PathBuf;
use std::process::Command;
use std::sync::atomic::{AtomicUsize, Ordering};

static NEXT: AtomicUsize = AtomicUsize::new(0);

struct Project {
    dir: PathBuf,
}

struct Run {
    code: i32,
    out: String,
    err: String,
}

impl Project {
    fn new(files: &[(&str, &str)]) -> Project {
        let dir = std::env::temp_dir().join(format!(
            "dependency-cruiser-test-{}-{}",
            std::process::id(),
            NEXT.fetch_add(1, Ordering::Relaxed)
        ));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let project = Project { dir };
        for (path, content) in files {
            project.file(path, content);
        }
        project
    }

    fn file(&self, path: &str, content: &str) {
        let full = self.dir.join(path);
        std::fs::create_dir_all(full.parent().unwrap()).unwrap();
        std::fs::write(full, content).unwrap();
    }

    fn read(&self, path: &str) -> String {
        std::fs::read_to_string(self.dir.join(path)).unwrap()
    }

    fn config(&self, json: &str) {
        self.file(".dependency-cruiser.json", json);
    }

    fn run(&self, args: &[&str]) -> Run {
        let output = Command::new(env!("CARGO_BIN_EXE_dependency-cruiser"))
            .args(args)
            .current_dir(&self.dir)
            .output()
            .unwrap();
        Run {
            code: output.status.code().unwrap_or(-1),
            out: String::from_utf8_lossy(&output.stdout).into_owned(),
            err: String::from_utf8_lossy(&output.stderr).into_owned(),
        }
    }
}

impl Drop for Project {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.dir);
    }
}

/// A single package with a layered `lib/`.
fn simple() -> Project {
    Project::new(&[
        ("pubspec.yaml", "name: shop\ndependencies:\n  http: ^1.0.0\ndev_dependencies:\n  test: any\n"),
        ("lib/main.dart", "import 'package:shop/ui/page.dart';\nimport 'dart:async';\nvoid main() {}\n"),
        ("lib/ui/page.dart", "import '../data/store.dart';\nimport 'package:http/http.dart' as http;\nclass Page {}\n"),
        ("lib/data/store.dart", "import 'dart:io';\nimport 'package:test/test.dart';\nimport 'package:yaml/yaml.dart';\nclass Store {}\n"),
        ("lib/unused.dart", "class Unused {}\n"),
        ("test/store_test.dart", "import 'package:shop/data/store.dart';\nimport 'missing.dart';\nvoid main() {}\n"),
    ])
}

#[test]
fn reports_a_forbidden_dependency_with_its_line_and_exits_with_the_error_count() {
    let p = simple();
    p.config(
        r#"{ "forbidden": [
          { "name": "ui-no-data", "severity": "error", "comment": "Go through a repository.",
            "from": { "path": "^lib/ui/" }, "to": { "path": "^lib/data/" } },
          { "name": "no-io", "severity": "warn", "from": {}, "to": { "path": "^dart:io$" } }
        ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 1, "{}{}", run.out, run.err);
    assert!(run.out.contains("  error ui-no-data: lib/ui/page.dart:1 → lib/data/store.dart"), "{}", run.out);
    assert!(run.out.contains("  warn no-io: lib/data/store.dart:1 → dart:io"), "{}", run.out);
    assert!(run.out.contains("✘ 2 dependency violations (1 errors, 1 warnings). 5 modules, 9 dependencies cruised."), "{}", run.out);
    assert!(!run.out.contains("Go through a repository."));

    let long = p.run(&["-T", "err-long"]);
    assert!(long.out.contains("    Go through a repository."), "{}", long.out);

    let clean = p.run(&["--no-config"]);
    assert_eq!(clean.code, 0);
    assert!(clean.out.contains("✔ no dependency violations found (5 modules, 9 dependencies cruised)"), "{}", clean.out);
}

#[test]
fn classifies_dependencies_by_how_the_pubspec_declares_them() {
    let p = simple();
    p.config(
        r#"{ "forbidden": [
          { "name": "dev", "severity": "error", "from": { "path": "^lib/" }, "to": { "dependencyTypes": ["pub-dev"] } },
          { "name": "undeclared", "severity": "error", "from": {}, "to": { "dependencyTypes": ["pub-no-pkg"] } },
          { "name": "unresolved", "severity": "error", "from": {}, "to": { "couldNotResolve": true } },
          { "name": "core-outside-data", "severity": "error", "from": { "pathNot": "^lib/data/" },
            "to": { "dependencyTypes": ["core"] } },
          { "name": "not-local", "severity": "info", "from": { "path": "^test/" },
            "to": { "dependencyTypesNot": ["local"] } }
        ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 4, "{}{}", run.out, run.err);
    assert!(run.out.contains("error dev: lib/data/store.dart:2 → package:test/test.dart"), "{}", run.out);
    assert!(run.out.contains("error undeclared: lib/data/store.dart:3 → package:yaml/yaml.dart"), "{}", run.out);
    assert!(run.out.contains("error unresolved: test/store_test.dart:2 → test/missing.dart"), "{}", run.out);
    assert!(run.out.contains("error core-outside-data: lib/main.dart:2 → dart:async"), "{}", run.out);
    assert!(!run.out.contains("not-local"), "{}", run.out);
}

/// A pub workspace: an app at the root and two packages.
fn monorepo() -> Project {
    Project::new(&[
        ("pubspec.yaml", "name: app\nworkspace:\n  - packages/domain\n  - packages/infra\ndependencies:\n  domain:\n  infra:\n"),
        ("packages/domain/pubspec.yaml", "name: domain\nresolution: workspace\n"),
        ("packages/infra/pubspec.yaml", "name: infra\nresolution: workspace\ndependencies:\n  domain:\n"),
        ("lib/main.dart", "import 'package:app/features/cart/cart.dart';\nimport 'package:app/features/pay/pay.dart';\n"),
        ("lib/features/cart/cart.dart", "import 'package:domain/order.dart';\nimport '../pay/pay.dart';\nimport 'cart_view.dart';\n"),
        ("lib/features/cart/cart_view.dart", "import 'package:infra/src/db.dart';\n"),
        ("lib/features/pay/pay.dart", "import 'package:domain/order.dart';\n"),
        ("packages/domain/lib/order.dart", "export 'src/money.dart';\n"),
        ("packages/domain/lib/src/money.dart", "import 'package:infra/infra.dart';\n"),
        ("packages/infra/lib/infra.dart", "export 'src/db.dart';\n"),
        ("packages/infra/lib/src/db.dart", "import 'dart:io';\nimport 'package:domain/order.dart';\n"),
    ])
}

#[test]
fn resolves_package_uris_across_a_workspace() {
    let p = monorepo();
    p.config(
        r#"{ "forbidden": [
          { "name": "domain-is-pure", "severity": "error",
            "from": { "path": "^packages/domain/" }, "to": { "path": "^packages/infra/|^dart:io$" } },
          { "name": "no-src-of-others", "severity": "error",
            "from": { "path": "^(packages/[^/]+|lib)/" },
            "to": { "path": "^packages/[^/]+/lib/src/", "pathNot": "^$1/" } },
          { "name": "undeclared-workspace-dep", "severity": "error",
            "from": {}, "to": { "dependencyTypes": ["pub-no-pkg"] } }
        ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 3, "{}{}", run.out, run.err);
    assert!(run.out.contains("error domain-is-pure: packages/domain/lib/src/money.dart:1 → packages/infra/lib/infra.dart"), "{}", run.out);
    assert!(run.out.contains("error no-src-of-others: lib/features/cart/cart_view.dart:1 → packages/infra/lib/src/db.dart"), "{}", run.out);
    // domain imports infra without declaring it; infra's own src imports are fine.
    assert!(run.out.contains("error undeclared-workspace-dep: packages/domain/lib/src/money.dart:1 → packages/infra/lib/infra.dart"), "{}", run.out);
    assert!(!run.out.contains("packages/infra/lib/infra.dart:1"), "{}", run.out);
}

#[test]
fn group_matching_isolates_peer_folders() {
    let p = monorepo();
    p.config(
        r#"{ "forbidden": [ { "name": "no-inter-feature", "severity": "error",
          "from": { "path": "^lib/features/([^/]+)/" },
          "to": { "path": "^lib/features/", "pathNot": "^lib/features/$1/" } } ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 1, "{}", run.out);
    assert!(run.out.contains("error no-inter-feature: lib/features/cart/cart.dart:2 → lib/features/pay/pay.dart"), "{}", run.out);
}

#[test]
fn finds_cycles_and_restricts_them_with_via() {
    let p = monorepo();
    p.config(
        r#"{ "forbidden": [
          { "name": "no-circular", "severity": "error", "from": { "path": "^packages/domain/lib/order" }, "to": { "circular": true } },
          { "name": "cycle-inside-domain", "severity": "error", "from": { "path": "^packages/domain/lib/order" },
            "to": { "circular": true, "viaOnly": { "path": "^packages/domain/" } } },
          { "name": "not-circular", "severity": "warn", "from": { "path": "^lib/features/pay/" }, "to": { "circular": false } }
        ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 1, "{}", run.out);
    let expected = "  error no-circular: packages/domain/lib/order.dart:1 → packages/domain/lib/src/money.dart\n      \
                    packages/domain/lib/src/money.dart →\n      packages/infra/lib/infra.dart →\n      \
                    packages/infra/lib/src/db.dart →\n      packages/domain/lib/order.dart →\n      \
                    packages/domain/lib/src/money.dart\n";
    assert!(run.out.contains(expected), "{}", run.out);
    assert!(!run.out.contains("cycle-inside-domain"), "{}", run.out);
    assert!(run.out.contains("warn not-circular: lib/features/pay/pay.dart:1 → packages/domain/lib/order.dart"), "{}", run.out);
}

/// A project whose entry point picks an implementation per platform.
fn conditional() -> Project {
    Project::new(&[
        ("pubspec.yaml", "name: app\n"),
        ("lib/main.dart", "import 'boot_stub.dart'\n    if (dart.library.io) 'boot_io.dart'\n    if (dart.library.js_interop) 'boot_web.dart';\nimport 'shared.dart';\n"),
        ("lib/boot_stub.dart", "void boot() {}\n"),
        ("lib/boot_io.dart", "import 'native/bindings.dart';\n"),
        ("lib/boot_web.dart", "import 'web/dom.dart';\n"),
        ("lib/shared.dart", "import 'dart:async';\n"),
        ("lib/native/bindings.dart", "import 'dart:ffi';\n"),
        ("lib/web/dom.dart", "import 'dart:js_interop';\n"),
        ("lib/dead.dart", "import 'shared.dart';\n"),
    ])
}

#[test]
fn reachability_follows_the_branch_a_platform_compiles() {
    let p = conditional();
    p.config(
        r#"{ "forbidden": [
          { "name": "web-no-ffi", "severity": "error", "platform": "web",
            "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^dart:ffi$", "reachable": true } },
          { "name": "vm-no-ffi", "severity": "error", "platform": "vm",
            "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^dart:ffi$", "reachable": true } },
          { "name": "vm-no-js", "severity": "error", "platform": "vm",
            "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^dart:js_interop$", "reachable": true } },
          { "name": "any-no-js", "severity": "warn",
            "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^dart:js_interop$", "reachable": true } },
          { "name": "no-dead-wood", "severity": "warn",
            "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^lib/", "reachable": false } }
        ] }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 1, "{}{}", run.out, run.err);
    let chain = "  error vm-no-ffi: lib/main.dart → dart:ffi\n      lib/main.dart →\n      lib/boot_io.dart →\n      \
                 lib/native/bindings.dart:1 →\n      dart:ffi\n";
    assert!(run.out.contains(chain), "{}", run.out);
    assert!(!run.out.contains("web-no-ffi"), "{}", run.out);
    assert!(!run.out.contains("vm-no-js"), "{}", run.out);
    assert!(run.out.contains("warn any-no-js: lib/main.dart → dart:js_interop"), "{}", run.out);
    assert!(run.out.contains("warn no-dead-wood: lib/dead.dart (unreachable)"), "{}", run.out);
    assert!(!run.out.contains("no-dead-wood: lib/shared.dart"), "{}", run.out);
}

#[test]
fn a_chain_stops_at_the_first_forbidden_module() {
    let p = monorepo();
    p.config(
        r#"{ "forbidden": [ { "name": "app-no-infra", "severity": "error",
          "from": { "path": "^lib/main\\.dart$" }, "to": { "path": "^packages/infra/", "reachable": true } } ] }"#,
    );
    let run = p.run(&[]);
    // infra.dart (through domain) and src/db.dart (through cart_view) are both
    // entered directly from outside infra; nothing behind them is reported.
    assert_eq!(run.code, 2, "{}", run.out);
    assert!(run.out.contains("error app-no-infra: lib/main.dart → packages/infra/lib/infra.dart"), "{}", run.out);
    assert!(run.out.contains("error app-no-infra: lib/main.dart → packages/infra/lib/src/db.dart"), "{}", run.out);
}

#[test]
fn orphans_dependents_required_and_allowed() {
    let p = simple();
    p.config(
        r#"{
          "forbidden": [
            { "name": "no-orphans", "severity": "error", "from": { "orphan": true, "pathNot": "^test/" }, "to": {} },
            { "name": "shared-enough", "severity": "warn", "from": { "path": "^lib/" },
              "module": { "path": "^lib/data/", "numberOfDependentsLessThan": 2 } }
          ],
          "required": [
            { "name": "pages-use-http", "severity": "error",
              "module": { "path": "^lib/(ui|data)/" }, "to": { "path": "^package:http/" } }
          ],
          "allowed": [
            { "from": {}, "to": { "path": "^(lib|test)/" } },
            { "from": {}, "to": { "dependencyTypes": ["core"] } },
            { "from": { "path": "^lib/ui/" }, "to": { "path": "^package:http/" } }
          ],
          "allowedSeverity": "info"
        }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 2, "{}{}", run.out, run.err);
    assert!(run.out.contains("error no-orphans: lib/unused.dart (orphan)"), "{}", run.out);
    assert!(run.out.contains("warn shared-enough: lib/data/store.dart (1 dependent)"), "{}", run.out);
    assert!(run.out.contains("error pages-use-http: lib/data/store.dart (lacks the required dependency)"), "{}", run.out);
    assert!(!run.out.contains("pages-use-http: lib/ui/page.dart"), "{}", run.out);
    assert!(run.out.contains("info not-in-allowed: lib/data/store.dart:2 → package:test/test.dart"), "{}", run.out);
    assert!(run.out.contains("info not-in-allowed: lib/data/store.dart:3 → package:yaml/yaml.dart"), "{}", run.out);
    assert_eq!(run.out.matches("not-in-allowed").count(), 2, "{}", run.out);
}

const LAYER_RULE: &str = r#"{ "forbidden": [ { "name": "ui-no-data", "severity": "error",
  "from": { "path": "^lib/ui/" }, "to": { "path": "^lib/data/" } } ],
  "options": { "baseline": { "staleEntriesSeverity": "error" } } }"#;

#[test]
fn known_violations_are_ignored_until_they_go_stale() {
    let p = simple();
    p.config(LAYER_RULE);
    assert_eq!(p.run(&[]).code, 1);

    let baseline = p.run(&["--baseline"]);
    assert_eq!(baseline.code, 0, "{}{}", baseline.out, baseline.err);
    assert!(baseline.out.contains("new     : 1"), "{}", baseline.out);
    let written = p.read(".dependency-cruiser-known-violations.json");
    assert_eq!(
        written,
        "[\n  {\n    \"type\": \"dependency\",\n    \"from\": \"lib/ui/page.dart\",\n    \"to\": \"lib/data/store.dart\",\n    \
         \"rule\": {\n      \"severity\": \"error\",\n      \"name\": \"ui-no-data\"\n    }\n  }\n]\n"
    );

    let ignored = p.run(&["--ignore-known"]);
    assert_eq!(ignored.code, 0, "{}", ignored.out);
    assert!(ignored.out.contains("⚠ 1 known violations ignored."), "{}", ignored.out);
    assert_eq!(p.run(&["--ignore-known", "--no-ignore-known"]).code, 1);

    // A new violation still fails, next to the known one.
    p.file("lib/ui/cart.dart", "import 'package:shop/data/store.dart';\n");
    let grown = p.run(&["--ignore-known"]);
    assert_eq!(grown.code, 1, "{}", grown.out);
    assert!(grown.out.contains("error ui-no-data: lib/ui/cart.dart:1 → lib/data/store.dart"), "{}", grown.out);
    assert!(!grown.out.contains("lib/ui/page.dart"), "{}", grown.out);

    // shrink-only never admits it.
    let shrink = p.run(&["--baseline", "--baseline-mode", "shrink-only"]);
    assert!(shrink.out.contains("new     : 1") && shrink.out.contains("same    : 1"), "{}", shrink.out);
    assert_eq!(p.read(".dependency-cruiser-known-violations.json"), written);
    std::fs::remove_file(p.dir.join("lib/ui/cart.dart")).unwrap();

    // Fixing the known violation makes its entry stale, which fails too.
    p.file("lib/ui/page.dart", "class Page {}\n");
    let stale = p.run(&["--ignore-known"]);
    assert_eq!(stale.code, 1, "{}", stale.out);
    assert!(stale.out.contains("error stale-known-violation: ui-no-data: lib/ui/page.dart → lib/data/store.dart"), "{}", stale.out);

    let shrunk = p.run(&["--baseline", "--baseline-mode", "shrink-only"]);
    assert!(shrunk.out.contains("stale   : 1"), "{}", shrunk.out);
    assert_eq!(p.read(".dependency-cruiser-known-violations.json"), "[]\n");
    assert_eq!(p.run(&["--ignore-known"]).code, 0);
}

#[test]
fn a_rule_that_matches_no_module_is_reported() {
    let p = simple();
    p.config(
        r#"{ "forbidden": [
          { "name": "moved-away", "severity": "error", "from": { "path": "^lib/domain/" }, "to": { "path": "^dart:io$" } },
          { "name": "half-moved", "severity": "error", "from": { "path": ["^lib/ui/", "^lib/widgets/"] }, "to": { "path": "^dart:io$" } },
          { "name": "everything", "severity": "error", "from": {}, "to": { "path": "^dart:mirrors$" } }
        ], "options": { "vacuousRules": "error" } }"#,
    );
    let run = p.run(&[]);
    assert_eq!(run.code, 2, "{}{}", run.out, run.err);
    assert!(run.out.contains("error moved-away: no module matches \"^lib/domain/\", so the rule checks nothing"), "{}", run.out);
    assert!(run.out.contains("error half-moved: no module matches \"^lib/widgets/\", so the rule checks nothing"), "{}", run.out);
    assert!(!run.out.contains("everything"), "{}", run.out);

    // Not something a known violations file can silence.
    p.run(&["--baseline"]);
    assert_eq!(p.read(".dependency-cruiser-known-violations.json"), "[]\n");
    assert_eq!(p.run(&["--ignore-known"]).code, 2);
}

#[test]
fn filters_prune_the_cruise() {
    let p = simple();
    p.file("build/generated.dart", "import 'dart:mirrors';\n");
    p.file(".hidden/secret.dart", "import 'dart:mirrors';\n");
    p.file("vendor/lib.dart", "import 'dart:mirrors';\n");
    p.file("lib/uses_vendor.dart", "import '../vendor/lib.dart';\n");
    #[cfg(unix)]
    std::os::unix::fs::symlink(&p.dir, p.dir.join("lib/loop")).unwrap();
    let rule = r#""forbidden": [ { "name": "no-mirrors", "severity": "error", "from": {}, "to": { "path": "^dart:mirrors$" } } ]"#;

    p.config(&format!("{{ {rule} }}"));
    let all = p.run(&[]);
    assert_eq!(all.code, 2, "{}", all.out);
    assert!(all.out.contains("build/generated.dart") && all.out.contains("vendor/lib.dart"), "{}", all.out);
    assert!(!all.out.contains(".hidden") && !all.out.contains("lib/loop"), "{}", all.out);

    p.config(&format!(r#"{{ {rule}, "options": {{ "exclude": ["^build/"], "doNotFollow": {{ "path": "^vendor/" }} }} }}"#));
    let filtered = p.run(&["-T", "json"]);
    assert_eq!(filtered.code, 0, "{}", filtered.out);
    assert!(!filtered.out.contains("build/generated.dart"), "{}", filtered.out);
    // Still a node, since lib/uses_vendor.dart depends on it, but never read.
    assert!(filtered.out.contains(r#"{ "source": "vendor/lib.dart", "followable": false, "dependencies": [] }"#), "{}", filtered.out);

    p.config(&format!(r#"{{ {rule}, "options": {{ "includeOnly": "^lib/" }} }}"#));
    let only = p.run(&["-T", "json"]);
    assert!(!only.out.contains("vendor/lib.dart") && !only.out.contains("dart:io"), "{}", only.out);
    assert!(only.out.contains(r#""resolved": "lib/ui/page.dart""#), "{}", only.out);

    // Command line filters replace the configured ones.
    p.config(&format!("{{ {rule} }}"));
    assert_eq!(p.run(&["-x", "^(build|vendor)/"]).code, 0);
}

#[test]
fn cruising_one_folder_follows_what_it_imports() {
    let p = monorepo();
    p.config(
        r#"{ "forbidden": [ { "name": "domain-is-pure", "severity": "error",
          "from": { "path": "^packages/domain/" }, "to": { "path": "^packages/infra/" } } ] }"#,
    );
    let run = p.run(&["lib/features/pay"]);
    assert_eq!(run.code, 1, "{}{}", run.out, run.err);
    assert!(run.out.contains("packages/domain/lib/src/money.dart:1 → packages/infra/lib/infra.dart"), "{}", run.out);
    assert!(run.out.contains("5 modules"), "{}", run.out);
    assert_eq!(p.run(&["nowhere"]).code, 2);
}

#[test]
fn refuses_a_configuration_it_cannot_honour() {
    let p = simple();
    p.config(r#"{ "forbidden": [ { "name": "x", "from": {}, "to": { "licence": "GPL" } } ] }"#);
    let unknown = p.run(&[]);
    assert_eq!(unknown.code, 2);
    assert!(unknown.err.contains("forbidden rule 'x': to: unknown key 'licence'"), "{}", unknown.err);

    p.config(r#"{ "forbidden": [ { "name": "x", "from": {}, "to": { "path": "^lib/(?!ui/)" } } ] }"#);
    let lookahead = p.run(&[]);
    assert_eq!(lookahead.code, 2);
    assert!(lookahead.err.contains("rule 'x': to.path: invalid regular expression"), "{}", lookahead.err);
    assert!(lookahead.err.contains("no lookahead"), "{}", lookahead.err);

    p.config(r#"{ "forbidden": [ { "name": "x", "platform": "ios", "from": {}, "to": {} } ] }"#);
    assert!(p.run(&[]).err.contains("unknown platform \"ios\" (known: web, vm)"));

    p.config(r#"{ "forbidden": [ { "name": "x", "from": {}, "to": { "dependencyTypes": ["npm"] } } ] }"#);
    assert!(p.run(&[]).err.contains("unknown dependency type \"npm\""));

    std::fs::remove_file(p.dir.join(".dependency-cruiser.json")).unwrap();
    p.file(".dependency-cruiser.js", "module.exports = {};\n");
    let script = p.run(&[]);
    assert_eq!(script.code, 2);
    assert!(script.err.contains("reads JSON only"), "{}", script.err);
}

#[test]
fn extends_a_shared_configuration() {
    let p = simple();
    p.file(
        "rules/base.json",
        r#"{ "forbidden": [ { "name": "ui-no-data", "severity": "error",
          "from": { "path": "^lib/ui/" }, "to": { "path": "^lib/data/" } } ] }"#,
    );
    p.config(r#"{ "extends": "./rules/base.json", "forbidden": [ { "name": "ui-no-data", "severity": "warn" } ] }"#);
    let run = p.run(&[]);
    assert_eq!(run.code, 0, "{}{}", run.out, run.err);
    assert!(run.out.contains("warn ui-no-data: lib/ui/page.dart:1 → lib/data/store.dart"), "{}", run.out);
}

#[test]
fn github_and_json_reporters() {
    let p = simple();
    p.config(LAYER_RULE);
    let github = p.run(&["-T", "github"]);
    assert_eq!(github.code, 1);
    assert!(
        github.out.contains("::error file=lib/ui/page.dart,line=1,title=dependency-cruiser%3A ui-no-data::lib/ui/page.dart%3A1 → lib/data/store.dart")
            || github.out.contains("::error file=lib/ui/page.dart,line=1,title=dependency-cruiser%3A ui-no-data::lib/ui/page.dart:1 → lib/data/store.dart"),
        "{}",
        github.out
    );

    let target = p.dir.join("report.json");
    let json = p.run(&["-T", "json", "-f", target.to_str().unwrap()]);
    assert_eq!(json.code, 1);
    assert!(json.out.is_empty());
    let report = p.read("report.json");
    assert!(report.contains(r#"{ "type": "dependency", "from": "lib/ui/page.dart", "to": "lib/data/store.dart", "line": 1, "rule": { "severity": "error", "name": "ui-no-data" } }"#), "{report}");
    assert!(report.contains(r#""dependencyTypes": ["import", "pub-dev"]"#), "{report}");
    assert!(report.contains(r#""totalCruised": 5"#), "{report}");
}

#[test]
fn init_writes_a_configuration_that_runs() {
    let p = simple();
    let init = p.run(&["--init"]);
    assert_eq!(init.code, 0, "{}", init.err);
    let run = p.run(&[]);
    assert!(run.err.is_empty(), "{}", run.err);
    assert_eq!(run.code, 2, "{}", run.out);
    assert!(run.out.contains("error not-to-dev-dep: lib/data/store.dart:2 → package:test/test.dart"), "{}", run.out);
    assert!(run.out.contains("error not-to-unresolvable: test/store_test.dart:2 → test/missing.dart"), "{}", run.out);
    assert!(run.out.contains("warn no-non-pubspec: lib/data/store.dart:3 → package:yaml/yaml.dart"), "{}", run.out);
    assert_eq!(p.run(&["--init"]).code, 2);
}
