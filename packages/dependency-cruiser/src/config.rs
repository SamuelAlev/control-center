//! Reads a `.dependency-cruiser.json` configuration: `extends`, `forbidden`,
//! `allowed`, `allowedSeverity`, `required` and `options`.
//!
//! Reading is strict on purpose. A condition this tool does not know would
//! otherwise be dropped silently, and a rule that lost a condition matches
//! more than its author meant, or nothing at all.

use crate::json::{self, Value};
use std::path::{Path, PathBuf};

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub enum Severity {
    Ignore,
    Info,
    Warn,
    Error,
}

impl Severity {
    pub fn parse(text: &str) -> Option<Severity> {
        match text {
            "ignore" => Some(Severity::Ignore),
            "info" => Some(Severity::Info),
            "warn" => Some(Severity::Warn),
            "error" => Some(Severity::Error),
            _ => None,
        }
    }

    pub fn name(self) -> &'static str {
        match self {
            Severity::Ignore => "ignore",
            Severity::Info => "info",
            Severity::Warn => "warn",
            Severity::Error => "error",
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum RuleKind {
    Forbidden,
    Allowed,
    Required,
}

#[derive(Debug, Clone, Default)]
pub struct PathCond {
    pub path: Vec<String>,
    pub path_not: Vec<String>,
}

impl PathCond {
    pub fn is_empty(&self) -> bool {
        self.path.is_empty() && self.path_not.is_empty()
    }
}

#[derive(Debug, Clone)]
pub struct RuleCfg {
    pub kind: RuleKind,
    pub name: String,
    pub comment: String,
    pub severity: Severity,
    /// Dart extension: only dependencies compiled on this platform count.
    pub platform: Option<String>,
    pub from: PathCond,
    pub from_orphan: Option<bool>,
    pub to: PathCond,
    pub to_types: Vec<String>,
    pub to_types_not: Vec<String>,
    pub could_not_resolve: Option<bool>,
    pub circular: Option<bool>,
    pub reachable: Option<bool>,
    pub dynamic: Option<bool>,
    pub ancestor: Option<bool>,
    pub via: Option<PathCond>,
    pub via_only: Option<PathCond>,
    /// `module` of a `required` rule or of a rule on dependents.
    pub module: Option<PathCond>,
    pub dependents_less_than: Option<u32>,
    pub dependents_more_than: Option<u32>,
}

#[derive(Debug, Clone, Default)]
pub struct Filter {
    pub path: Vec<String>,
    pub types: Vec<String>,
    pub dynamic: Option<bool>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BaselineMode {
    Full,
    ShrinkOnly,
    Format,
}

impl BaselineMode {
    pub fn parse(text: &str) -> Option<BaselineMode> {
        match text {
            "full" => Some(BaselineMode::Full),
            "shrink-only" => Some(BaselineMode::ShrinkOnly),
            "format" => Some(BaselineMode::Format),
            _ => None,
        }
    }
}

#[derive(Debug, Clone)]
pub struct Options {
    pub do_not_follow: Filter,
    pub exclude: Filter,
    pub include_only: Vec<String>,
    pub base_dir: Option<String>,
    pub baseline_mode: BaselineMode,
    pub stale_severity: Severity,
    /// Dart extension: severity of a rule whose `from` matches no module.
    pub vacuous_rules: Severity,
    /// Dart extension: platform name to the `dart.library.*` conditions that
    /// hold on it. At most four.
    pub platforms: Vec<(String, Vec<String>)>,
}

impl Default for Options {
    fn default() -> Self {
        let list = |items: &[&str]| items.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        Options {
            do_not_follow: Filter::default(),
            exclude: Filter::default(),
            include_only: Vec::new(),
            base_dir: None,
            baseline_mode: BaselineMode::Full,
            stale_severity: Severity::Warn,
            vacuous_rules: Severity::Warn,
            platforms: vec![
                (
                    "web".to_string(),
                    list(&[
                        "dart.library.js_interop",
                        "dart.library.js",
                        "dart.library.js_util",
                        "dart.library.html",
                        "dart.library.web",
                    ]),
                ),
                (
                    "vm".to_string(),
                    list(&["dart.library.io", "dart.library.ffi", "dart.library.isolate"]),
                ),
            ],
        }
    }
}

#[derive(Debug, Clone)]
pub struct Config {
    pub rules: Vec<RuleCfg>,
    pub allowed_severity: Severity,
    pub options: Options,
}

impl Default for Config {
    fn default() -> Self {
        Config { rules: Vec::new(), allowed_severity: Severity::Warn, options: Options::default() }
    }
}

pub const DEFAULT_CONFIG_NAMES: [&str; 2] = [".dependency-cruiser.json", ".dependency-cruiser.jsonc"];
const SCRIPT_CONFIG_NAMES: [&str; 6] = [
    ".dependency-cruiser.js",
    ".dependency-cruiser.cjs",
    ".dependency-cruiser.mjs",
    ".dependency-cruiser.ts",
    ".dependency-cruiser.cts",
    ".dependency-cruiser.mts",
];

/// The configuration file in `dir`, if it holds one.
pub fn find_default(dir: &Path) -> Result<Option<PathBuf>, String> {
    for name in DEFAULT_CONFIG_NAMES {
        let candidate = dir.join(name);
        if candidate.is_file() {
            return Ok(Some(candidate));
        }
    }
    for name in SCRIPT_CONFIG_NAMES {
        if dir.join(name).is_file() {
            return Err(format!(
                "found {name}, but this dependency-cruiser reads JSON only: \
                 move the rules to .dependency-cruiser.json (comments are allowed)"
            ));
        }
    }
    Ok(None)
}

pub fn load(path: &Path) -> Result<Config, String> {
    let mut seen = Vec::new();
    let merged = load_merged(path, &mut seen)?;
    from_value(&merged).map_err(|e| format!("{}: {e}", path.display()))
}

fn load_merged(path: &Path, seen: &mut Vec<PathBuf>) -> Result<Value, String> {
    let key = path.canonicalize().unwrap_or_else(|_| path.to_path_buf());
    if seen.contains(&key) {
        return Err(format!("{}: 'extends' loops back to itself", path.display()));
    }
    seen.push(key);
    let text =
        std::fs::read_to_string(path).map_err(|e| format!("cannot read {}: {e}", path.display()))?;
    let value = json::parse(&text).map_err(|e| format!("{}: {e}", path.display()))?;
    let Value::Obj(fields) = value else {
        return Err(format!("{}: the configuration must be an object", path.display()));
    };
    let mut bases: Vec<String> = Vec::new();
    let mut own: Vec<(String, Value)> = Vec::new();
    for (key, value) in fields {
        if key == "extends" {
            bases = string_list(&value)
                .ok_or_else(|| format!("{}: 'extends' must be a string or an array of strings", path.display()))?;
        } else if key != "$schema" {
            own.push((key, value));
        }
    }
    let dir = path.parent().unwrap_or(Path::new("."));
    let mut result = Value::Obj(Vec::new());
    for base in bases {
        let base_value = load_merged(&dir.join(&base), seen)?;
        result = merge(result, base_value);
    }
    seen.pop();
    Ok(merge(result, Value::Obj(own)))
}

/// Merges `over` into `base` the way dependency-cruiser merges `extends`.
fn merge(base: Value, over: Value) -> Value {
    let (Value::Obj(mut out), Value::Obj(over)) = (base, over) else {
        unreachable!("configurations are objects");
    };
    for (key, value) in over {
        let slot = out.iter_mut().find(|(k, _)| *k == key);
        match (key.as_str(), slot) {
            ("forbidden" | "required", Some((_, Value::Arr(existing)))) => {
                if let Value::Arr(rules) = value {
                    for rule in rules {
                        let name = rule.get("name").and_then(Value::as_str).map(str::to_string);
                        let same = name.as_ref().and_then(|n| {
                            existing
                                .iter_mut()
                                .find(|r| r.get("name").and_then(Value::as_str) == Some(n.as_str()))
                        });
                        match (same, rule) {
                            (Some(Value::Obj(target)), Value::Obj(attrs)) => {
                                for (k, v) in attrs {
                                    match target.iter_mut().find(|(tk, _)| *tk == k) {
                                        Some(entry) => entry.1 = v,
                                        None => target.push((k, v)),
                                    }
                                }
                            }
                            (_, rule) => existing.push(rule),
                        }
                    }
                } else {
                    out.push((key, value));
                }
            }
            ("allowed", Some((_, Value::Arr(existing)))) => {
                if let Value::Arr(rules) = value {
                    for rule in rules {
                        if !existing.contains(&rule) {
                            existing.push(rule);
                        }
                    }
                } else {
                    out.push((key, value));
                }
            }
            ("options", Some((_, Value::Obj(existing)))) => {
                if let Value::Obj(options) = value {
                    for (k, v) in options {
                        match existing.iter_mut().find(|(ek, _)| *ek == k) {
                            Some(entry) => entry.1 = v,
                            None => existing.push((k, v)),
                        }
                    }
                } else {
                    out.push((key, value));
                }
            }
            (_, Some(entry)) => entry.1 = value,
            (_, None) => out.push((key, value)),
        }
    }
    Value::Obj(out)
}

fn string_list(value: &Value) -> Option<Vec<String>> {
    match value {
        Value::Str(s) => Some(vec![s.clone()]),
        Value::Arr(items) => items.iter().map(|v| v.as_str().map(str::to_string)).collect(),
        _ => None,
    }
}

/// Reads an object's keys once each and refuses the ones nobody asked for.
struct Fields<'a> {
    what: String,
    fields: &'a [(String, Value)],
    used: Vec<bool>,
}

impl<'a> Fields<'a> {
    fn new(what: impl Into<String>, value: &'a Value) -> Result<Fields<'a>, String> {
        let what = what.into();
        match value {
            Value::Obj(fields) => Ok(Fields { what, fields, used: vec![false; fields.len()] }),
            other => Err(format!("{what} must be an object, not {}", other.type_name())),
        }
    }

    fn take(&mut self, key: &str) -> Option<&'a Value> {
        let index = self.fields.iter().position(|(k, _)| k == key)?;
        self.used[index] = true;
        Some(&self.fields[index].1)
    }

    fn string(&mut self, key: &str) -> Result<Option<String>, String> {
        match self.take(key) {
            None => Ok(None),
            Some(Value::Str(s)) => Ok(Some(s.clone())),
            Some(other) => Err(format!("{}: '{key}' must be a string, not {}", self.what, other.type_name())),
        }
    }

    fn boolean(&mut self, key: &str) -> Result<Option<bool>, String> {
        match self.take(key) {
            None => Ok(None),
            Some(Value::Bool(b)) => Ok(Some(*b)),
            Some(other) => Err(format!("{}: '{key}' must be true or false, not {}", self.what, other.type_name())),
        }
    }

    fn count(&mut self, key: &str) -> Result<Option<u32>, String> {
        match self.take(key) {
            None => Ok(None),
            Some(Value::Num(n)) if *n >= 0.0 && n.fract() == 0.0 && *n <= u32::MAX as f64 => Ok(Some(*n as u32)),
            Some(_) => Err(format!("{}: '{key}' must be a whole number", self.what)),
        }
    }

    fn strings(&mut self, key: &str) -> Result<Vec<String>, String> {
        match self.take(key) {
            None => Ok(Vec::new()),
            Some(value) => string_list(value)
                .ok_or_else(|| format!("{}: '{key}' must be a string or an array of strings", self.what)),
        }
    }

    fn severity(&mut self, key: &str) -> Result<Option<Severity>, String> {
        match self.string(key)? {
            None => Ok(None),
            Some(text) => Severity::parse(&text)
                .map(Some)
                .ok_or_else(|| format!("{}: '{key}' must be error, warn, info or ignore, not \"{text}\"", self.what)),
        }
    }

    fn finish(self) -> Result<(), String> {
        for (index, (key, _)) in self.fields.iter().enumerate() {
            if self.used[index] {
                continue;
            }
            let hint = match key.as_str() {
                "license" | "licenseNot" => " (pub packages carry no license field to match)",
                "exoticallyRequired" | "exoticRequire" | "exoticRequireNot" | "preCompilationOnly"
                | "moreThanOneDependencyType" => " (a JavaScript condition with no Dart equivalent)",
                "moreUnstable" | "scope" => " (not supported by this implementation)",
                "viaNot" | "viaSomeNot" => " (deprecated upstream: use viaOnly.pathNot or via.pathNot)",
                _ => "",
            };
            return Err(format!("{}: unknown key '{key}'{hint}", self.what));
        }
        Ok(())
    }
}

fn path_cond(fields: &mut Fields) -> Result<PathCond, String> {
    Ok(PathCond { path: fields.strings("path")?, path_not: fields.strings("pathNot")? })
}

fn via_cond(what: String, value: Option<&Value>) -> Result<Option<PathCond>, String> {
    let Some(value) = value else { return Ok(None) };
    let mut fields = Fields::new(what, value)?;
    let cond = path_cond(&mut fields)?;
    fields.finish()?;
    Ok(Some(cond))
}

fn rule(kind: RuleKind, index: usize, value: &Value) -> Result<RuleCfg, String> {
    let section = match kind {
        RuleKind::Forbidden => "forbidden",
        RuleKind::Allowed => "allowed",
        RuleKind::Required => "required",
    };
    let label = match value.get("name").and_then(Value::as_str) {
        Some(name) => format!("{section} rule '{name}'"),
        None => format!("{section} rule #{}", index + 1),
    };
    let mut fields = Fields::new(label.clone(), value)?;
    let name = fields.string("name")?.unwrap_or_else(|| match kind {
        RuleKind::Allowed => "not-in-allowed".to_string(),
        _ => "unnamed".to_string(),
    });
    let comment = fields.string("comment")?.unwrap_or_default();
    let severity = fields.severity("severity")?.unwrap_or(Severity::Warn);
    let platform = fields.string("platform")?;
    if let Some(scope) = fields.string("scope")? {
        if scope != "module" {
            return Err(format!("{label}: scope \"{scope}\" is not supported, only \"module\""));
        }
    }

    let mut rule = RuleCfg {
        kind,
        name,
        comment,
        severity,
        platform,
        from: PathCond::default(),
        from_orphan: None,
        to: PathCond::default(),
        to_types: Vec::new(),
        to_types_not: Vec::new(),
        could_not_resolve: None,
        circular: None,
        reachable: None,
        dynamic: None,
        ancestor: None,
        via: None,
        via_only: None,
        module: None,
        dependents_less_than: None,
        dependents_more_than: None,
    };

    if let Some(value) = fields.take("from") {
        let mut from = Fields::new(format!("{label}: from"), value)?;
        rule.from = path_cond(&mut from)?;
        rule.from_orphan = from.boolean("orphan")?;
        from.finish()?;
    }
    if let Some(value) = fields.take("module") {
        let mut module = Fields::new(format!("{label}: module"), value)?;
        rule.module = Some(path_cond(&mut module)?);
        rule.dependents_less_than = module.count("numberOfDependentsLessThan")?;
        rule.dependents_more_than = module.count("numberOfDependentsMoreThan")?;
        module.finish()?;
    }
    if let Some(value) = fields.take("to") {
        let mut to = Fields::new(format!("{label}: to"), value)?;
        rule.to = path_cond(&mut to)?;
        rule.to_types = to.strings("dependencyTypes")?;
        rule.to_types_not = to.strings("dependencyTypesNot")?;
        rule.could_not_resolve = to.boolean("couldNotResolve")?;
        rule.circular = to.boolean("circular")?;
        rule.reachable = to.boolean("reachable")?;
        rule.dynamic = to.boolean("dynamic")?;
        rule.ancestor = to.boolean("ancestor")?;
        rule.via = via_cond(format!("{label}: to.via"), to.take("via"))?;
        rule.via_only = via_cond(format!("{label}: to.viaOnly"), to.take("viaOnly"))?;
        to.finish()?;
    }
    fields.finish()?;

    let dependents = rule.dependents_less_than.is_some() || rule.dependents_more_than.is_some();
    match kind {
        RuleKind::Required => {
            if rule.module.is_none() {
                return Err(format!("{label}: a required rule needs a 'module'"));
            }
            if dependents || rule.from_orphan.is_some() || !rule.from.is_empty() {
                return Err(format!("{label}: a required rule takes 'module' and 'to' only"));
            }
            if rule.reachable == Some(false) || rule.circular.is_some() {
                return Err(format!("{label}: a required rule's 'to' takes no circular or reachable: false"));
            }
        }
        _ => {
            if rule.module.is_some() && !dependents {
                return Err(format!(
                    "{label}: 'module' needs numberOfDependentsLessThan or numberOfDependentsMoreThan"
                ));
            }
        }
    }
    if dependents && kind != RuleKind::Forbidden {
        return Err(format!("{label}: rules on dependents work in 'forbidden' only"));
    }
    if rule.reachable.is_some() && kind == RuleKind::Allowed {
        return Err(format!("{label}: 'reachable' is not supported in 'allowed'"));
    }
    if rule.from_orphan.is_some() && kind == RuleKind::Allowed {
        return Err(format!("{label}: 'orphan' is not supported in 'allowed'"));
    }
    if rule.reachable.is_some() && rule.circular.is_some() {
        return Err(format!("{label}: 'reachable' and 'circular' cannot be combined"));
    }
    if (rule.via.is_some() || rule.via_only.is_some()) && rule.circular != Some(true) {
        return Err(format!("{label}: 'via' and 'viaOnly' need circular: true"));
    }
    Ok(rule)
}

fn filter(what: &str, value: &Value, allow_types: bool, allow_dynamic: bool) -> Result<Filter, String> {
    if let Some(path) = string_list(value) {
        return Ok(Filter { path, ..Filter::default() });
    }
    let mut fields = Fields::new(format!("options.{what}"), value)?;
    let mut out = Filter { path: fields.strings("path")?, ..Filter::default() };
    if allow_types {
        out.types = fields.strings("dependencyTypes")?;
    }
    if allow_dynamic {
        out.dynamic = fields.boolean("dynamic")?;
    }
    fields.finish()?;
    Ok(out)
}

fn options(value: &Value) -> Result<Options, String> {
    let mut out = Options::default();
    let mut fields = Fields::new("options", value)?;
    if let Some(v) = fields.take("doNotFollow") {
        out.do_not_follow = filter("doNotFollow", v, true, false)?;
    }
    if let Some(v) = fields.take("exclude") {
        out.exclude = filter("exclude", v, false, true)?;
    }
    if let Some(v) = fields.take("includeOnly") {
        out.include_only = filter("includeOnly", v, false, false)?.path;
    }
    out.base_dir = fields.string("baseDir")?;
    // Accepted for compatibility: analysis no rule asks for is always skipped.
    fields.boolean("skipAnalysisNotInRules")?;
    if let Some(v) = fields.take("baseline") {
        let mut baseline = Fields::new("options.baseline", v)?;
        if let Some(mode) = baseline.string("mode")? {
            out.baseline_mode = BaselineMode::parse(&mode)
                .ok_or_else(|| format!("options.baseline: mode must be full, shrink-only or format, not \"{mode}\""))?;
        }
        if let Some(severity) = baseline.severity("staleEntriesSeverity")? {
            out.stale_severity = severity;
        }
        baseline.finish()?;
    }
    if let Some(severity) = fields.severity("vacuousRules")? {
        out.vacuous_rules = severity;
    }
    if let Some(v) = fields.take("platforms") {
        let Value::Obj(entries) = v else {
            return Err("options.platforms must be an object of name to condition list".to_string());
        };
        out.platforms.clear();
        for (name, conditions) in entries {
            let conditions = string_list(conditions)
                .ok_or_else(|| format!("options.platforms.{name} must be an array of strings"))?;
            out.platforms.push((name.clone(), conditions));
        }
        if out.platforms.len() > 4 {
            return Err("options.platforms holds at most four platforms".to_string());
        }
    }
    fields.finish()?;
    Ok(out)
}

fn from_value(value: &Value) -> Result<Config, String> {
    let mut config = Config::default();
    let mut fields = Fields::new("configuration", value)?;
    for (key, kind) in [
        ("forbidden", RuleKind::Forbidden),
        ("allowed", RuleKind::Allowed),
        ("required", RuleKind::Required),
    ] {
        match fields.take(key) {
            None => {}
            Some(Value::Arr(items)) => {
                for (index, item) in items.iter().enumerate() {
                    config.rules.push(rule(kind, index, item)?);
                }
            }
            Some(other) => return Err(format!("'{key}' must be an array, not {}", other.type_name())),
        }
    }
    if let Some(severity) = fields.severity("allowedSeverity")? {
        config.allowed_severity = severity;
    }
    if let Some(v) = fields.take("options") {
        config.options = options(v)?;
    }
    fields.finish()?;
    Ok(config)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn parse(text: &str) -> Result<Config, String> {
        from_value(&json::parse(text).unwrap())
    }

    #[test]
    fn reads_rules_and_options() {
        let config = parse(
            r#"{
              "forbidden": [{
                "name": "a", "severity": "error", "platform": "web",
                "from": { "path": ["^lib/", "^bin/"], "pathNot": "x" },
                "to": { "path": "^dart:ffi$", "reachable": true }
              }],
              "allowed": [{ "from": {}, "to": {} }],
              "allowedSeverity": "error",
              "options": { "exclude": ["^build/"], "baseline": { "staleEntriesSeverity": "error" } }
            }"#,
        )
        .unwrap();
        assert_eq!(config.rules.len(), 2);
        assert_eq!(config.rules[0].from.path, vec!["^lib/", "^bin/"]);
        assert_eq!(config.rules[0].reachable, Some(true));
        assert_eq!(config.rules[1].name, "not-in-allowed");
        assert_eq!(config.allowed_severity, Severity::Error);
        assert_eq!(config.options.exclude.path, vec!["^build/"]);
        assert_eq!(config.options.stale_severity, Severity::Error);
    }

    #[test]
    fn refuses_what_it_does_not_understand() {
        assert!(parse(r#"{"forbiden": []}"#).unwrap_err().contains("unknown key 'forbiden'"));
        let err = parse(r#"{"forbidden":[{"name":"l","from":{},"to":{"license":"GPL"}}]}"#).unwrap_err();
        assert!(err.contains("unknown key 'license'"), "{err}");
        assert!(parse(r#"{"forbidden":[{"from":{},"to":{"pathnot":"x"}}]}"#).is_err());
        assert!(parse(r#"{"forbidden":[{"severity":"fatal","from":{},"to":{}}]}"#).is_err());
        assert!(parse(r#"{"required":[{"to":{}}]}"#).is_err());
        assert!(parse(r#"{"forbidden":[{"scope":"folder","from":{},"to":{}}]}"#).is_err());
    }

    #[test]
    fn extends_merges_named_rules_and_options() {
        let base = json::parse(
            r#"{"forbidden":[{"name":"a","severity":"error","from":{},"to":{"path":"x"}}],
                "allowed":[{"from":{},"to":{}}],
                "options":{"exclude":"^a","includeOnly":"^lib"}}"#,
        )
        .unwrap();
        let own = json::parse(
            r#"{"forbidden":[{"name":"a","severity":"warn"},{"name":"b","from":{},"to":{}}],
                "allowed":[{"from":{},"to":{}}],
                "options":{"exclude":"^b"}}"#,
        )
        .unwrap();
        let config = from_value(&merge(base, own)).unwrap();
        assert_eq!(config.rules.iter().filter(|r| r.kind == RuleKind::Forbidden).count(), 2);
        assert_eq!(config.rules[0].severity, Severity::Warn);
        assert_eq!(config.rules[0].to.path, vec!["x"]);
        assert_eq!(config.rules.iter().filter(|r| r.kind == RuleKind::Allowed).count(), 1);
        assert_eq!(config.options.exclude.path, vec!["^b"]);
        assert_eq!(config.options.include_only, vec!["^lib"]);
    }
}
