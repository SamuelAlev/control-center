# Ratchet allowlists

Each `.txt` file here is a shrinking allowlist read by a ratchet test. The test
fails when a file breaks the rule without being listed (a new violation: fix it
instead of listing it) or when a listed path no longer breaks the rule or was
deleted (a stale entry: prune it). Remove an entry in the same change that fixes
the file. An empty list is a hard ban.

Format: one repo-relative path per line. Blank lines and `#` comments are ignored.

| File | Rule | Test |
| --- | --- | --- |
| `material_components.txt` | `lib/` files still using a banned Material component widget | `architecture_constraints_test.dart` |
| `domain_entities_without_equality.txt` | `cc_domain` entity files without `==`/`hashCode` | `architecture_constraints_test.dart` |
| `domain_value_objects_without_equality.txt` | `cc_domain` value-object files without `==`/`hashCode` | `architecture_constraints_test.dart` |
| `domain_repositories_without_implementations.txt` | `cc_domain` repository interfaces with no implementation | `architecture_constraints_test.dart` |
| `rtl_physical_geometry.txt` | files using physical-edge geometry that should mirror under RTL | `rtl_directionality_ratchet_test.dart` |

Import boundaries are not listed here. Which file may import which is a rule in
`.dependency-cruiser.json` at the repository root, and the violations that
predate a rule are in `.dependency-cruiser-known-violations.json`, which follows
the same contract: a new violation fails, and so does an entry that no longer
occurs. Run `scripts/dependency_cruiser.sh`; after fixing a file, drop its entry
with `scripts/dependency_cruiser.sh --baseline --baseline-mode shrink-only`.
