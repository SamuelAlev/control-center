//! Reporters (`err`, `err-long`, `github`, `json`, `baseline`) and the known
//! violations file.

use crate::config::Severity;
use crate::dart;
use crate::graph::{Graph, K_EXTERNAL, K_NOT_FOLLOWED, K_UNRESOLVED};
use crate::json::{self, quote, Value};
use crate::rules::{RuleSet, VKind, Violation, NONE};
use std::collections::HashSet;
use std::fmt::Write as _;
use std::path::Path;

/// What identifies a violation across runs: rule, from and to. Severity is
/// left out, so re-grading a rule does not empty the known violations.
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Key {
    pub rule: String,
    pub from: String,
    pub to: String,
}

#[derive(Debug, Clone)]
pub struct Known {
    pub key: Key,
    pub kind: String,
    pub severity: String,
}

pub fn key_of(g: &Graph, set: &RuleSet, v: &Violation) -> Key {
    let from = g.path(v.from).to_string();
    Key {
        rule: set.rules[v.rule].cfg.name.clone(),
        // A violation of a module alone names it at both ends, as upstream does.
        to: if v.to == NONE { from.clone() } else { g.path(v.to).to_string() },
        from,
    }
}

fn kind_name(kind: VKind) -> &'static str {
    match kind {
        VKind::Dependency => "dependency",
        VKind::Cycle => "cycle",
        VKind::Reachable => "reachability",
        VKind::Module | VKind::Required => "module",
        VKind::Vacuous => "vacuous",
    }
}

pub fn read_known(path: &Path) -> Result<Vec<Known>, String> {
    let text = std::fs::read_to_string(path).map_err(|e| format!("cannot read {}: {e}", path.display()))?;
    let value = json::parse(&text).map_err(|e| format!("{}: {e}", path.display()))?;
    let Value::Arr(items) = value else {
        return Err(format!("{}: known violations must be an array", path.display()));
    };
    let mut out = Vec::with_capacity(items.len());
    for (index, item) in items.iter().enumerate() {
        let field = |key: &str| item.get(key).and_then(Value::as_str);
        let rule = item.get("rule");
        let name = rule.and_then(|r| r.get("name")).and_then(Value::as_str);
        let (Some(from), Some(to), Some(name)) = (field("from"), field("to"), name) else {
            return Err(format!("{}: entry #{} needs 'from', 'to' and 'rule.name'", path.display(), index + 1));
        };
        out.push(Known {
            key: Key { rule: name.to_string(), from: from.to_string(), to: to.to_string() },
            kind: field("type").unwrap_or("dependency").to_string(),
            severity: rule.and_then(|r| r.get("severity")).and_then(Value::as_str).unwrap_or("error").to_string(),
        });
    }
    Ok(out)
}

/// One entry per line, sorted, so a change to the file reads as its diff.
pub fn write_known(entries: &[Known]) -> String {
    let mut sorted: Vec<&Known> = entries.iter().collect();
    sorted.sort_by(|a, b| a.key.cmp(&b.key));
    sorted.dedup_by(|b, a| a.key == b.key);
    let mut out = String::from("[");
    for (index, entry) in sorted.iter().enumerate() {
        out.push_str(if index == 0 { "\n" } else { ",\n" });
        // The layout a JSON formatter produces, so that format-on-save and
        // the next --baseline agree and a change is one entry's lines.
        let _ = write!(
            out,
            "  {{\n    \"type\": {},\n    \"from\": {},\n    \"to\": {},\n    \"rule\": {{\n      \"severity\": {},\n      \"name\": {}\n    }}\n  }}",
            quote(&entry.kind),
            quote(&entry.key.from),
            quote(&entry.key.to),
            quote(&entry.severity),
            quote(&entry.key.rule)
        );
    }
    out.push_str(if sorted.is_empty() { "]\n" } else { "\n]\n" });
    out
}

pub fn known_of(g: &Graph, set: &RuleSet, v: &Violation) -> Known {
    Known {
        key: key_of(g, set, v),
        kind: kind_name(v.kind).to_string(),
        severity: set.severity(v).name().to_string(),
    }
}

pub struct Outcome<'a> {
    pub g: &'a Graph,
    pub set: &'a RuleSet,
    /// Violations to report, most severe first.
    pub violations: Vec<&'a Violation>,
    /// How many violations the known violations file silenced.
    pub ignored: usize,
    /// Known violations that no longer occur.
    pub stale: Vec<Known>,
    pub stale_severity: Severity,
}

pub struct Counts {
    pub error: usize,
    pub warn: usize,
    pub info: usize,
}

impl Outcome<'_> {
    pub fn counts(&self) -> Counts {
        let mut counts = Counts { error: 0, warn: 0, info: 0 };
        let stale = std::iter::repeat_n(self.stale_severity, self.stale.len());
        for severity in self.violations.iter().map(|v| self.set.severity(v)).chain(stale) {
            match severity {
                Severity::Error => counts.error += 1,
                Severity::Warn => counts.warn += 1,
                Severity::Info => counts.info += 1,
                Severity::Ignore => {}
            }
        }
        counts
    }

    fn headline(&self, v: &Violation) -> String {
        let g = self.g;
        match v.kind {
            VKind::Dependency | VKind::Cycle => format!("{}:{} → {}", g.path(v.from), v.line, g.path(v.to)),
            VKind::Reachable => format!("{} → {}", g.path(v.from), g.path(v.to)),
            VKind::Module if v.note.is_empty() => g.path(v.from).to_string(),
            VKind::Module => format!("{} ({})", g.path(v.from), v.note),
            VKind::Required => format!("{} (lacks the required dependency)", g.path(v.from)),
            VKind::Vacuous => format!("no module matches \"{}\", so the rule checks nothing", v.note),
        }
    }

    /// The modules a cycle or a chain passes through, one per line.
    fn trail(&self, v: &Violation, out: &mut String) {
        let g = self.g;
        match v.kind {
            VKind::Cycle => {
                for node in &v.via {
                    let _ = writeln!(out, "      {} →", g.path(*node));
                }
                let _ = writeln!(out, "      {}", g.path(v.to));
            }
            VKind::Reachable => {
                for (index, node) in v.via.iter().enumerate() {
                    if index + 1 == v.via.len() {
                        let _ = writeln!(out, "      {}:{} →", g.path(*node), v.line);
                    } else {
                        let _ = writeln!(out, "      {} →", g.path(*node));
                    }
                }
                let _ = writeln!(out, "      {}", g.path(v.to));
            }
            _ => {}
        }
    }

    fn summary(&self, out: &mut String) {
        let counts = self.counts();
        let total = counts.error + counts.warn + counts.info;
        let cruised = format!("{} modules, {} dependencies cruised", self.g.module_count, self.g.edges.len());
        if total == 0 {
            let _ = writeln!(out, "\n✔ no dependency violations found ({cruised})");
        } else {
            let _ = writeln!(
                out,
                "\n✘ {total} dependency violations ({} errors, {} warnings). {cruised}.",
                counts.error, counts.warn
            );
        }
        if self.ignored > 0 {
            let _ = writeln!(
                out,
                "⚠ {} known violations ignored. Run with --no-ignore-known to see them.",
                self.ignored
            );
        }
    }

    fn stale_lines(&self, out: &mut String) {
        if self.stale.is_empty() || self.stale_severity == Severity::Ignore {
            return;
        }
        for entry in &self.stale {
            let target = if entry.key.to == entry.key.from { String::new() } else { format!(" → {}", entry.key.to) };
            let _ = writeln!(
                out,
                "  {} stale-known-violation: {}: {}{target}",
                self.stale_severity.name(),
                entry.key.rule,
                entry.key.from
            );
        }
        let _ = writeln!(
            out,
            "\n    These known violations no longer occur. Remove them from the known violations\n    \
             file: run with --baseline --baseline-mode shrink-only."
        );
    }

    pub fn err(&self, long: bool) -> String {
        let mut out = String::new();
        let mut index = 0;
        while index < self.violations.len() {
            let rule = self.violations[index].rule;
            let mut end = index;
            while end < self.violations.len() && self.violations[end].rule == rule {
                let v = self.violations[end];
                let name = &self.set.rules[v.rule].cfg.name;
                let _ = writeln!(out, "  {} {name}: {}", self.set.severity(v).name(), self.headline(v));
                self.trail(v, &mut out);
                end += 1;
            }
            let comment = &self.set.rules[rule].cfg.comment;
            if long && !comment.is_empty() {
                out.push('\n');
                for line in wrap(comment, 76) {
                    let _ = writeln!(out, "    {line}");
                }
                out.push('\n');
            }
            index = end;
        }
        self.stale_lines(&mut out);
        self.summary(&mut out);
        out
    }

    /// GitHub Actions workflow commands, one annotation per violation.
    pub fn github(&self) -> String {
        let mut out = String::new();
        let data = |text: &str| text.replace('%', "%25").replace('\r', "%0D").replace('\n', "%0A");
        let property = |text: &str| data(text).replace(':', "%3A").replace(',', "%2C");
        for v in &self.violations {
            let cfg = &self.set.rules[v.rule].cfg;
            let level = match self.set.severity(v) {
                Severity::Error => "error",
                Severity::Warn => "warning",
                _ => "notice",
            };
            let mut message = self.headline(v);
            if !cfg.comment.is_empty() {
                message.push_str("\n\n");
                message.push_str(&cfg.comment);
            }
            let title = property(&format!("dependency-cruiser: {}", cfg.name));
            if v.from == NONE {
                let _ = writeln!(out, "::{level} title={title}::{}", data(&message));
            } else {
                // A chain is annotated where it crosses into the forbidden module.
                let file = if v.kind == VKind::Reachable { *v.via.last().unwrap_or(&v.from) } else { v.from };
                let _ = writeln!(
                    out,
                    "::{level} file={},line={},title={title}::{}",
                    property(self.g.path(file)),
                    v.line.max(1),
                    data(&message)
                );
            }
        }
        for entry in &self.stale {
            let level = match self.stale_severity {
                Severity::Error => "error",
                Severity::Warn => "warning",
                Severity::Info => "notice",
                Severity::Ignore => continue,
            };
            let _ = writeln!(
                out,
                "::{level} title=dependency-cruiser%3A stale known violation::{}",
                data(&format!(
                    "{}: {} → {} no longer occurs. Remove it from the known violations file.",
                    entry.key.rule, entry.key.from, entry.key.to
                ))
            );
        }
        out.push_str(&self.err(true));
        out
    }

    pub fn baseline(&self, all: &[Violation]) -> String {
        let entries: Vec<Known> = all
            .iter()
            .filter(|v| v.kind != VKind::Vacuous && self.set.severity(v) != Severity::Ignore)
            .map(|v| known_of(self.g, self.set, v))
            .collect();
        write_known(&entries)
    }

    pub fn json(&self) -> String {
        let g = self.g;
        let mut out = String::from("{\n  \"modules\": [");
        let mut first = true;
        for node in 0..g.node_count() as u32 {
            out.push_str(if first { "\n" } else { ",\n" });
            first = false;
            let kind = g.kind[node as usize];
            let _ = write!(out, "    {{ \"source\": {}", quote(g.path(node)));
            if kind & K_EXTERNAL != 0 {
                out.push_str(", \"external\": true");
            }
            if kind & K_UNRESOLVED != 0 {
                out.push_str(", \"couldNotResolve\": true");
            }
            if kind & K_NOT_FOLLOWED != 0 {
                out.push_str(", \"followable\": false");
            }
            out.push_str(", \"dependencies\": [");
            for (index, edge) in g.out(node).iter().enumerate() {
                out.push_str(if index == 0 { "\n" } else { ",\n" });
                let types: Vec<String> = dart::TYPE_NAMES
                    .iter()
                    .filter(|(_, mask)| edge.flags & mask != 0)
                    .map(|(name, _)| quote(name))
                    .collect();
                let platforms: Vec<String> = g
                    .platforms
                    .names
                    .iter()
                    .enumerate()
                    .filter(|(i, _)| edge.flags & (1 << (dart::PLATFORM_SHIFT + *i as u16)) != 0)
                    .map(|(_, name)| quote(name))
                    .collect();
                let _ = write!(
                    out,
                    "      {{ \"resolved\": {}, \"line\": {}, \"couldNotResolve\": {}, \"dependencyTypes\": [{}], \"platforms\": [{}] }}",
                    quote(g.path(edge.to)),
                    edge.line,
                    edge.flags & dart::T_UNKNOWN != 0,
                    types.join(", "),
                    platforms.join(", ")
                );
            }
            out.push_str(if g.out(node).is_empty() { "] }" } else { "\n    ] }" });
        }
        out.push_str("\n  ],\n  \"summary\": {\n    \"violations\": [");
        for (index, v) in self.violations.iter().enumerate() {
            out.push_str(if index == 0 { "\n" } else { ",\n" });
            let cfg = &self.set.rules[v.rule].cfg;
            let _ = write!(out, "      {{ \"type\": {}", quote(kind_name(v.kind)));
            if v.from != NONE {
                let to = if v.to == NONE { v.from } else { v.to };
                let _ = write!(out, ", \"from\": {}, \"to\": {}", quote(g.path(v.from)), quote(g.path(to)));
            }
            if v.line > 0 {
                let _ = write!(out, ", \"line\": {}", v.line);
            }
            if !v.via.is_empty() {
                let via: Vec<String> = v.via.iter().map(|n| quote(g.path(*n))).collect();
                let label = if v.kind == VKind::Cycle { "cycle" } else { "via" };
                let _ = write!(out, ", \"{label}\": [{}]", via.join(", "));
            }
            if !v.note.is_empty() {
                let _ = write!(out, ", \"note\": {}", quote(&v.note));
            }
            let _ = write!(
                out,
                ", \"rule\": {{ \"severity\": {}, \"name\": {} }} }}",
                quote(self.set.severity(v).name()),
                quote(&cfg.name)
            );
        }
        out.push_str(if self.violations.is_empty() { "],\n" } else { "\n    ],\n" });
        out.push_str("    \"staleKnownViolations\": [");
        for (index, entry) in self.stale.iter().enumerate() {
            out.push_str(if index == 0 { "\n" } else { ",\n" });
            let _ = write!(
                out,
                "      {{ \"from\": {}, \"to\": {}, \"rule\": {{ \"name\": {} }} }}",
                quote(&entry.key.from),
                quote(&entry.key.to),
                quote(&entry.key.rule)
            );
        }
        out.push_str(if self.stale.is_empty() { "],\n" } else { "\n    ],\n" });
        let counts = self.counts();
        let _ = write!(
            out,
            "    \"error\": {},\n    \"warn\": {},\n    \"info\": {},\n    \"ignore\": {},\n    \
             \"totalCruised\": {},\n    \"totalDependenciesCruised\": {}\n  }}\n}}\n",
            counts.error,
            counts.warn,
            counts.info,
            self.ignored,
            g.module_count,
            g.edges.len()
        );
        out
    }
}

fn wrap(text: &str, width: usize) -> Vec<String> {
    let mut lines = Vec::new();
    for paragraph in text.split('\n') {
        let mut line = String::new();
        for word in paragraph.split_whitespace() {
            if !line.is_empty() && line.chars().count() + 1 + word.chars().count() > width {
                lines.push(std::mem::take(&mut line));
            }
            if !line.is_empty() {
                line.push(' ');
            }
            line.push_str(word);
        }
        lines.push(line);
    }
    lines
}

/// Splits the violations into the ones to report and the ones a known
/// violations file silences, and finds the known entries that went stale.
pub fn apply_known<'a>(
    g: &'a Graph,
    set: &'a RuleSet,
    all: &'a [Violation],
    known: Option<&[Known]>,
    stale_severity: Severity,
) -> Outcome<'a> {
    let keys: HashSet<&Key> = known.unwrap_or(&[]).iter().map(|k| &k.key).collect();
    let mut seen: HashSet<Key> = HashSet::new();
    let mut violations = Vec::new();
    let mut ignored = 0;
    for v in all {
        if set.severity(v) == Severity::Ignore {
            continue;
        }
        if v.kind != VKind::Vacuous && !keys.is_empty() {
            let key = key_of(g, set, v);
            if keys.contains(&key) {
                seen.insert(key);
                ignored += 1;
                continue;
            }
        }
        violations.push(v);
    }
    let mut stale: Vec<Known> =
        known.unwrap_or(&[]).iter().filter(|k| !seen.contains(&k.key)).cloned().collect();
    stale.sort_by(|a, b| a.key.cmp(&b.key));
    stale.dedup_by(|b, a| a.key == b.key);
    Outcome { g, set, violations, ignored, stale, stale_severity }
}
