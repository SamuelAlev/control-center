//! dependency-cruiser for Dart: validates the import graph of a Dart or
//! Flutter project against the rules in `.dependency-cruiser.json`.

mod config;
mod dart;
mod graph;
mod json;
mod pubspec;
mod report;
mod rules;

use config::{BaselineMode, Config, Severity};
use std::collections::HashSet;
use std::path::{Path, PathBuf};
use std::time::Instant;

const KNOWN_VIOLATIONS: &str = ".dependency-cruiser-known-violations.json";

const HELP: &str = "\
Usage: dependency-cruiser [options] [files-or-directories]

Validates the dependencies of Dart files against the rules in
.dependency-cruiser.json. Cruises the current directory when no file or
directory is given.

Options:
  -c, --config [file]         read rules and options from [file]
                              (default: .dependency-cruiser.json)
      --no-config             cruise without a configuration
  -T, --output-type <type>    err (default), err-long, github, json,
                              baseline or null
  -f, --output-to <file>      write the report to <file> ('-' is stdout)
  -i, --ignore-known [file]   ignore the violations listed in [file]
                              (default: .dependency-cruiser-known-violations.json)
      --no-ignore-known       report known violations too
  -b, --baseline [file]       create or update the known violations file
      --baseline-mode <mode>  full (default), shrink-only or format
  -I, --include-only <regex>  only include modules matching the regex
  -x, --exclude <regex>       leave out modules matching the regex
  -X, --do-not-follow <regex> include modules matching the regex, but not
                              their dependencies
  -j, --jobs <n>              worker threads (default: cores, at most 8)
      --stats                 print timings and sizes to stderr
      --init                  write a starter .dependency-cruiser.json
      --info                  list dependency types and platforms
  -V, --version               print the version
  -h, --help                  print this help

Exits with the number of violations of severity 'error' (at most 255).
";

const INIT_CONFIG: &str = r#"// dependency-cruiser configuration. Paths are regular expressions matched
// against paths relative to this file's folder, with forward slashes. A
// dependency on a file outside the cruised packages is matched by its URI:
// "dart:io", "package:http/http.dart".
{
  "forbidden": [
    {
      "name": "no-circular",
      "severity": "warn",
      "comment": "This dependency is part of a circular relationship. Break the cycle by moving the shared piece into a file both sides can import.",
      "from": {},
      "to": { "circular": true }
    },
    {
      "name": "not-to-unresolvable",
      "severity": "error",
      "comment": "This file depends on something that is not on disk. Generated files are left out: they appear after a build.",
      "from": {},
      "to": { "couldNotResolve": true, "pathNot": "\\.(g|freezed|mocks|gr|config)\\.dart$" }
    },
    {
      "name": "not-to-test",
      "severity": "error",
      "comment": "Shipped code depends on test code.",
      "from": { "path": "(^|/)(lib|bin)/" },
      "to": { "path": "(^|/)test/" }
    },
    {
      "name": "not-to-dev-dep",
      "severity": "error",
      "comment": "Shipped code imports a package that pubspec.yaml lists under dev_dependencies only, so it is missing for anyone who depends on this package.",
      "from": { "path": "(^|/)(lib|bin)/" },
      "to": { "dependencyTypes": ["pub-dev"] }
    },
    {
      "name": "no-non-pubspec",
      "severity": "warn",
      "comment": "This file imports a package its pubspec.yaml does not declare. It resolves only because another dependency brings it along.",
      "from": {},
      "to": { "dependencyTypes": ["pub-no-pkg"] }
    },
    {
      "name": "no-package-internals",
      "severity": "warn",
      "comment": "This file imports the src/ folder of another package. Import the package's public libraries instead.",
      "from": {},
      "to": { "path": "^package:[^/]+/src/" }
    }
  ],
  "options": {
    "exclude": ["(^|/)(build|node_modules)/"]
  }
}
"#;

#[derive(Default)]
struct Args {
    roots: Vec<String>,
    config: Option<String>,
    no_config: bool,
    output_type: String,
    output_to: Option<String>,
    ignore_known: Option<String>,
    baseline: Option<String>,
    baseline_mode: Option<BaselineMode>,
    include_only: Option<String>,
    exclude: Option<String>,
    do_not_follow: Option<String>,
    jobs: Option<usize>,
    stats: bool,
    init: bool,
    info: bool,
}

/// The next argument when it names a JSON file: `--config src` cruises `src`
/// with the default configuration rather than reading `src` as one.
fn optional_file(args: &[String], at: &mut usize) -> Option<String> {
    let next = args.get(*at + 1)?;
    if next.starts_with('-') || !(next.ends_with(".json") || next.ends_with(".jsonc")) {
        return None;
    }
    *at += 1;
    Some(next.clone())
}

fn parse_args(args: &[String]) -> Result<Option<Args>, String> {
    let mut out = Args { output_type: "err".to_string(), ..Args::default() };
    let mut at = 0;
    let mut only_roots = false;
    while at < args.len() {
        let arg = args[at].as_str();
        let (flag, inline) = match arg.split_once('=') {
            Some((flag, value)) if flag.starts_with("--") => (flag, Some(value.to_string())),
            _ => (arg, None),
        };
        let value = |name: &str, at: &mut usize| -> Result<String, String> {
            if let Some(value) = inline.clone() {
                return Ok(value);
            }
            *at += 1;
            args.get(*at).cloned().ok_or_else(|| format!("{name} needs a value"))
        };
        if only_roots || !arg.starts_with('-') || arg == "-" {
            out.roots.push(arg.to_string());
            at += 1;
            continue;
        }
        match flag {
            "--" => only_roots = true,
            "-h" | "--help" => {
                print!("{HELP}");
                return Ok(None);
            }
            "-V" | "--version" => {
                println!("{}", env!("CARGO_PKG_VERSION"));
                return Ok(None);
            }
            "-c" | "--config" | "-v" | "--validate" => {
                out.no_config = false;
                out.config = inline.clone().or_else(|| optional_file(args, &mut at));
            }
            "--no-config" => {
                out.no_config = true;
                out.config = None;
            }
            "-T" | "--output-type" => out.output_type = value("--output-type", &mut at)?,
            "-f" | "--output-to" => out.output_to = Some(value("--output-to", &mut at)?),
            "-i" | "--ignore-known" => {
                out.ignore_known =
                    Some(inline.clone().or_else(|| optional_file(args, &mut at)).unwrap_or(KNOWN_VIOLATIONS.to_string()));
            }
            "--no-ignore-known" => out.ignore_known = None,
            "-b" | "--baseline" => {
                out.baseline =
                    Some(inline.clone().or_else(|| optional_file(args, &mut at)).unwrap_or(KNOWN_VIOLATIONS.to_string()));
            }
            "--baseline-mode" => {
                let mode = value("--baseline-mode", &mut at)?;
                out.baseline_mode = Some(
                    BaselineMode::parse(&mode)
                        .ok_or_else(|| format!("--baseline-mode must be full, shrink-only or format, not \"{mode}\""))?,
                );
            }
            "-I" | "--include-only" => out.include_only = Some(value("--include-only", &mut at)?),
            "-x" | "--exclude" => out.exclude = Some(value("--exclude", &mut at)?),
            "-X" | "--do-not-follow" => out.do_not_follow = Some(value("--do-not-follow", &mut at)?),
            "-j" | "--jobs" => {
                let jobs = value("--jobs", &mut at)?;
                out.jobs = Some(jobs.parse::<usize>().ok().filter(|n| *n > 0).ok_or("--jobs needs a positive number")?);
            }
            "--stats" => out.stats = true,
            "--init" => out.init = true,
            "--info" => out.info = true,
            other => return Err(format!("unknown option {other} (see --help)")),
        }
        at += 1;
    }
    if !matches!(out.output_type.as_str(), "err" | "err-long" | "github" | "json" | "baseline" | "null") {
        return Err(format!(
            "unknown output type \"{}\" (known: err, err-long, github, json, baseline, null)",
            out.output_type
        ));
    }
    Ok(Some(out))
}

fn emit(target: Option<&str>, text: &str) -> Result<(), String> {
    match target {
        None | Some("-") => {
            use std::io::Write;
            // A closed pipe (`| head`) is not an error worth a panic.
            let _ = std::io::stdout().lock().write_all(text.as_bytes());
            Ok(())
        }
        Some(path) => std::fs::write(path, text).map_err(|e| format!("cannot write {path}: {e}")),
    }
}

fn info(config: &Config) {
    println!("dependency-cruiser {} for Dart\n", env!("CARGO_PKG_VERSION"));
    println!("Dependency types (dependencyTypes, dependencyTypesNot):");
    for (name, meaning) in [
        ("import", "an import directive"),
        ("export", "an export directive"),
        ("part", "a part directive"),
        ("deferred", "imported 'deferred as' (also matched by 'dynamic: true')"),
        ("conditional", "the default or a branch of an import with 'if (dart.library.x)'"),
        ("core", "a dart: library"),
        ("local", "a file of the same package"),
        ("workspace", "a file of another package in the cruised tree"),
        ("pub", "a package listed under dependencies in the importing package's pubspec.yaml"),
        ("pub-dev", "a package listed under dev_dependencies only"),
        ("pub-no-pkg", "a package the importing package's pubspec.yaml does not list"),
        ("unknown", "could not be resolved"),
    ] {
        println!("  {name:<12} {meaning}");
    }
    println!("\nPlatforms (rule attribute 'platform'; options.platforms):");
    for (name, conditions) in &config.options.platforms {
        println!("  {name:<12} {}", conditions.join(", "));
    }
}

fn run() -> Result<i32, String> {
    let raw: Vec<String> = std::env::args().skip(1).collect();
    let Some(args) = parse_args(&raw)? else { return Ok(0) };
    let cwd = std::env::current_dir().map_err(|e| format!("cannot read the current directory: {e}"))?;

    if args.init {
        let target = cwd.join(config::DEFAULT_CONFIG_NAMES[0]);
        if target.exists() {
            return Err(format!("{} already exists", config::DEFAULT_CONFIG_NAMES[0]));
        }
        std::fs::write(&target, INIT_CONFIG).map_err(|e| format!("cannot write {}: {e}", target.display()))?;
        println!("Wrote {}. Run dependency-cruiser to check the project against it.", config::DEFAULT_CONFIG_NAMES[0]);
        return Ok(0);
    }

    let started = Instant::now();
    let config_path: Option<PathBuf> = if args.no_config {
        None
    } else {
        match &args.config {
            Some(path) => Some(cwd.join(path)),
            None => config::find_default(&cwd)?,
        }
    };
    let mut config = match &config_path {
        Some(path) => config::load(path)?,
        None => Config::default(),
    };
    if let Some(pattern) = args.exclude {
        config.options.exclude.path = vec![pattern];
    }
    if let Some(pattern) = args.include_only {
        config.options.include_only = vec![pattern];
    }
    if let Some(pattern) = args.do_not_follow {
        config.options.do_not_follow.path = vec![pattern];
    }
    if args.info {
        info(&config);
        return Ok(0);
    }

    let base: PathBuf = match &config.options.base_dir {
        Some(dir) => cwd.join(dir),
        None => cwd.clone(),
    };
    let jobs = args
        .jobs
        .unwrap_or_else(|| std::thread::available_parallelism().map(|n| n.get()).unwrap_or(4).min(8));
    let roots = if args.roots.is_empty() { vec![".".to_string()] } else { args.roots.clone() };

    let filters = graph::Filters::new(&config.options)?;
    let platforms = dart::Platforms::new(&config.options.platforms);
    let walked = graph::walk(&base, &roots, &filters)?;
    let walked_at = started.elapsed();
    let file_count = walked.files.len();
    let g = graph::build(&base, walked, &filters, platforms, jobs);
    let built_at = started.elapsed();
    for warning in &g.warnings {
        eprintln!("dependency-cruiser: warning: {warning}");
    }

    let set = rules::compile_rules(&config, &g)?;
    let all = rules::evaluate(&g, &set, jobs)?;
    let evaluated_at = started.elapsed();

    if args.stats {
        let ms = |d: std::time::Duration| d.as_secs_f64() * 1000.0;
        eprintln!(
            "dependency-cruiser: {} files gathered in {:.1} ms; {} modules, {} nodes, {} dependencies, {} packages \
             read in {:.1} ms; {} rules checked in {:.1} ms; graph {} KiB; {} threads",
            file_count,
            ms(walked_at),
            g.module_count,
            g.node_count(),
            g.edges.len(),
            g.packages.len(),
            ms(built_at - walked_at),
            set.rules.len(),
            ms(evaluated_at - built_at),
            g.bytes() / 1024,
            jobs
        );
    }

    if let Some(file) = &args.baseline {
        return update_baseline(&base, file, args.baseline_mode.unwrap_or(config.options.baseline_mode), &g, &set, &all);
    }

    let known = match &args.ignore_known {
        Some(file) => Some(report::read_known(&base.join(file))?),
        None => None,
    };
    let outcome = report::apply_known(&g, &set, &all, known.as_deref(), config.options.stale_severity);
    let text = match args.output_type.as_str() {
        "err" => outcome.err(false),
        "err-long" => outcome.err(true),
        "github" => outcome.github(),
        "json" => outcome.json(),
        "baseline" => outcome.baseline(&all),
        _ => String::new(),
    };
    emit(args.output_to.as_deref(), &text)?;
    Ok(outcome.counts().error.min(255) as i32)
}

fn update_baseline(
    base: &Path,
    file: &str,
    mode: BaselineMode,
    g: &graph::Graph,
    set: &rules::RuleSet,
    all: &[rules::Violation],
) -> Result<i32, String> {
    let path = base.join(file);
    let existing = if path.is_file() { report::read_known(&path)? } else { Vec::new() };
    let current: Vec<report::Known> = all
        .iter()
        .filter(|v| v.kind != rules::VKind::Vacuous && set.severity(v) != Severity::Ignore)
        .map(|v| report::known_of(g, set, v))
        .collect();
    let existing_keys: HashSet<&report::Key> = existing.iter().map(|k| &k.key).collect();
    let current_keys: HashSet<&report::Key> = current.iter().map(|k| &k.key).collect();
    let new = current_keys.difference(&existing_keys).count();
    let same = current_keys.intersection(&existing_keys).count();
    let stale = existing_keys.difference(&current_keys).count();
    let entries: Vec<report::Known> = match mode {
        BaselineMode::Full => current.clone(),
        BaselineMode::ShrinkOnly => current.iter().filter(|k| existing_keys.contains(&k.key)).cloned().collect(),
        BaselineMode::Format => existing.clone(),
    };
    let written = report::write_known(&entries);
    std::fs::write(&path, &written).map_err(|e| format!("cannot write {}: {e}", path.display()))?;
    let kept = written.lines().count().saturating_sub(2);
    println!("baseline  : {kept} violations in {file}\n\n  new     : {new}\n  same    : {same}\n  stale   : {stale}");
    if mode == BaselineMode::ShrinkOnly && new > 0 {
        println!("\n{new} new violations were left out (shrink-only): they still fail a cruise.");
    }
    Ok(0)
}

/// Rust ignores SIGPIPE, which turns `dependency-cruiser | head` into a
/// panic on the first write after the reader left. Restore the default, so
/// the process ends quietly as other command line tools do.
#[cfg(unix)]
fn restore_sigpipe() {
    extern "C" {
        fn signal(signum: i32, handler: usize) -> usize;
    }
    const SIGPIPE: i32 = 13;
    const SIG_DFL: usize = 0;
    // SAFETY: called once before any thread starts; SIG_DFL is a valid handler.
    unsafe {
        signal(SIGPIPE, SIG_DFL);
    }
}

#[cfg(not(unix))]
fn restore_sigpipe() {}

fn main() {
    restore_sigpipe();
    match run() {
        Ok(code) => std::process::exit(code),
        Err(message) => {
            eprintln!("dependency-cruiser: {message}");
            std::process::exit(2);
        }
    }
}
