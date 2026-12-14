//! Compiles the rules of a configuration and evaluates them over a graph.

use crate::config::{Config, PathCond, RuleCfg, RuleKind, Severity};
use crate::dart;
use crate::graph::{compile, joined, unknown_type, Edge, Graph, Reverse};
use regex::{Captures, Regex};
use std::collections::HashMap;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex, OnceLock};

pub const NONE: u32 = u32::MAX;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum VKind {
    /// One dependency breaks a rule.
    Dependency,
    /// A dependency that closes a cycle; `via` holds the cycle.
    Cycle,
    /// `to` is reachable from `from`; `via` holds the chain.
    Reachable,
    /// A module breaks a rule by itself: an orphan, an unreachable module,
    /// a module with too few or too many dependents.
    Module,
    /// A module lacks a dependency a `required` rule demands.
    Required,
    /// The `from` of a rule matches no module, so the rule checks nothing.
    Vacuous,
}

#[derive(Debug, Clone)]
pub struct Violation {
    pub rule: usize,
    pub kind: VKind,
    pub from: u32,
    pub to: u32,
    pub line: u16,
    pub via: Vec<u32>,
    pub note: String,
}

enum Pat {
    None,
    Static(Regex),
    /// Holds `$1`-style references to the groups `from.path` captured.
    Dynamic(String),
}

impl Pat {
    fn new(patterns: &[String], what: &str) -> Result<Pat, String> {
        if patterns.is_empty() {
            return Ok(Pat::None);
        }
        let source = patterns.join("|");
        let bytes = source.as_bytes();
        let dynamic = (0..bytes.len().saturating_sub(1)).any(|i| bytes[i] == b'$' && bytes[i + 1].is_ascii_digit());
        if dynamic {
            // Prove the pattern compiles with empty groups, so a mistake
            // surfaces at load rather than on the first matching module.
            compile(&substitute(&source, None), what)?;
            Ok(Pat::Dynamic(source))
        } else {
            compile(&source, what).map(Pat::Static)
        }
    }

    fn is_dynamic(&self) -> bool {
        matches!(self, Pat::Dynamic(_))
    }
}

/// Replaces `$N` with the text group N captured, escaped to match literally.
fn substitute(template: &str, captures: Option<&Captures>) -> String {
    let bytes = template.as_bytes();
    let mut out = String::with_capacity(template.len() + 16);
    let mut i = 0;
    let mut plain = 0;
    while i < bytes.len() {
        if bytes[i] == b'$' && i + 1 < bytes.len() && bytes[i + 1].is_ascii_digit() {
            out.push_str(&template[plain..i]);
            let mut end = i + 1;
            while end < bytes.len() && bytes[end].is_ascii_digit() {
                end += 1;
            }
            let group: usize = template[i + 1..end].parse().unwrap_or(usize::MAX);
            if let Some(text) = captures.and_then(|c| c.get(group)) {
                out.push_str(&regex::escape(text.as_str()));
            }
            i = end;
            plain = end;
        } else {
            i += 1;
        }
    }
    out.push_str(&template[plain..]);
    out
}

struct Cond {
    path: Option<Regex>,
    path_not: Option<Regex>,
    /// Each alternative of `path` on its own, for the vacuity check.
    alternatives: Vec<(String, Regex)>,
}

impl Cond {
    fn new(cond: &PathCond, what: &str) -> Result<Cond, String> {
        let mut alternatives = Vec::new();
        for pattern in &cond.path {
            alternatives.push((pattern.clone(), compile(pattern, &format!("{what}.path"))?));
        }
        Ok(Cond {
            path: joined(&cond.path, &format!("{what}.path"))?,
            path_not: joined(&cond.path_not, &format!("{what}.pathNot"))?,
            alternatives,
        })
    }

    fn matches(&self, path: &str) -> bool {
        self.path.as_ref().is_none_or(|re| re.is_match(path))
            && !self.path_not.as_ref().is_some_and(|re| re.is_match(path))
    }
}

pub struct Compiled {
    pub cfg: RuleCfg,
    platform: u16,
    types: u16,
    types_not: u16,
    from: Cond,
    module: Option<Cond>,
    to_path: Pat,
    to_path_not: Pat,
    via: Option<(Pat, Pat)>,
    via_only: Option<(Pat, Pat)>,
}

pub struct RuleSet {
    pub rules: Vec<Compiled>,
    /// Index of the synthetic rule that reports dependencies no `allowed`
    /// rule covers, when the configuration has an `allowed` section.
    pub not_in_allowed: Option<usize>,
    vacuous: Severity,
}

impl RuleSet {
    pub fn severity(&self, violation: &Violation) -> Severity {
        match violation.kind {
            VKind::Vacuous => self.vacuous,
            _ => self.rules[violation.rule].cfg.severity,
        }
    }
}

fn type_masks(names: &[String], what: &str) -> Result<u16, String> {
    let mut mask = 0;
    for name in names {
        mask |= dart::type_mask(name).ok_or_else(|| unknown_type(what, name))?;
    }
    Ok(mask)
}

fn via_pats(cond: &Option<PathCond>, what: &str) -> Result<Option<(Pat, Pat)>, String> {
    match cond {
        None => Ok(None),
        Some(cond) => Ok(Some((
            Pat::new(&cond.path, &format!("{what}.path"))?,
            Pat::new(&cond.path_not, &format!("{what}.pathNot"))?,
        ))),
    }
}

pub fn compile_rules(config: &Config, g: &Graph) -> Result<RuleSet, String> {
    let mut rules = Vec::with_capacity(config.rules.len() + 1);
    let mut has_allowed = false;
    for cfg in &config.rules {
        let what = format!("rule '{}'", cfg.name);
        let platform = match &cfg.platform {
            None => 0,
            Some(name) => g.platforms.flag(name).ok_or_else(|| {
                format!("{what}: unknown platform \"{name}\" (known: {})", g.platforms.names.join(", "))
            })?,
        };
        let compiled = Compiled {
            platform,
            types: type_masks(&cfg.to_types, &format!("{what}: to.dependencyTypes"))?,
            types_not: type_masks(&cfg.to_types_not, &format!("{what}: to.dependencyTypesNot"))?,
            from: Cond::new(&cfg.from, &format!("{what}: from"))?,
            module: match &cfg.module {
                Some(module) => Some(Cond::new(module, &format!("{what}: module"))?),
                None => None,
            },
            to_path: Pat::new(&cfg.to.path, &format!("{what}: to.path"))?,
            to_path_not: Pat::new(&cfg.to.path_not, &format!("{what}: to.pathNot"))?,
            via: via_pats(&cfg.via, &format!("{what}: to.via"))?,
            via_only: via_pats(&cfg.via_only, &format!("{what}: to.viaOnly"))?,
            cfg: cfg.clone(),
        };
        let dynamic = compiled.to_path.is_dynamic() || compiled.to_path_not.is_dynamic();
        if dynamic && (cfg.reachable == Some(false) || cfg.dependents_less_than.is_some() || cfg.dependents_more_than.is_some()) {
            return Err(format!(
                "{what}: group references ($1) cannot be used here: the rule matches many 'from' modules at once"
            ));
        }
        has_allowed |= cfg.kind == RuleKind::Allowed;
        rules.push(compiled);
    }
    let mut not_in_allowed = None;
    if has_allowed {
        let cfg = RuleCfg {
            kind: RuleKind::Forbidden,
            name: "not-in-allowed".to_string(),
            comment: "This dependency matches none of the rules in the 'allowed' section.".to_string(),
            severity: config.allowed_severity,
            platform: None,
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
        not_in_allowed = Some(rules.len());
        rules.push(Compiled {
            platform: 0,
            types: 0,
            types_not: 0,
            from: Cond { path: None, path_not: None, alternatives: Vec::new() },
            module: None,
            to_path: Pat::None,
            to_path_not: Pat::None,
            via: None,
            via_only: None,
            cfg,
        });
    }
    Ok(RuleSet { rules, not_in_allowed, vacuous: config.options.vacuous_rules })
}

/// Strongly connected components of the module graph under an edge filter.
struct Components {
    of: Vec<u32>,
}

fn components(g: &Graph, ok: impl Fn(&Edge) -> bool) -> Components {
    let n = g.node_count();
    let mut index = vec![NONE; n];
    let mut low = vec![0u32; n];
    let mut of = vec![NONE; n];
    let mut on_stack = vec![false; n];
    let mut stack: Vec<u32> = Vec::new();
    let mut calls: Vec<(u32, u32)> = Vec::new();
    let mut next = 0u32;
    let mut component = 0u32;
    for start in 0..n as u32 {
        if !g.is_module(start) || index[start as usize] != NONE {
            continue;
        }
        calls.push((start, 0));
        while let Some(top) = calls.len().checked_sub(1) {
            let (node, mut position) = calls[top];
            let v = node as usize;
            if index[v] == NONE {
                index[v] = next;
                low[v] = next;
                next += 1;
                stack.push(node);
                on_stack[v] = true;
            }
            let edges = g.out(node);
            let mut descend = NONE;
            while (position as usize) < edges.len() {
                let edge = &edges[position as usize];
                position += 1;
                let w = edge.to as usize;
                if !g.is_module(edge.to) || !ok(edge) {
                    continue;
                }
                if index[w] == NONE {
                    descend = edge.to;
                    break;
                }
                if on_stack[w] {
                    low[v] = low[v].min(index[w]);
                }
            }
            calls[top].1 = position;
            if descend != NONE {
                calls.push((descend, 0));
                continue;
            }
            calls.pop();
            if let Some(&(parent, _)) = calls.last() {
                low[parent as usize] = low[parent as usize].min(low[v]);
            }
            if low[v] == index[v] {
                loop {
                    let w = stack.pop().expect("component stack");
                    on_stack[w as usize] = false;
                    of[w as usize] = component;
                    if w == node {
                        break;
                    }
                }
                component += 1;
            }
        }
    }
    Components { of }
}

struct Shared<'a> {
    g: &'a Graph,
    set: &'a RuleSet,
    reverse: OnceLock<Reverse>,
    components: Mutex<HashMap<(u16, u16, u16), Arc<Components>>>,
}

impl Shared<'_> {
    fn reverse(&self) -> &Reverse {
        self.reverse.get_or_init(|| Reverse::new(self.g))
    }

    fn components(&self, rule: &Compiled) -> Arc<Components> {
        let key = (rule.platform, rule.types, rule.types_not);
        let mut cache = self.components.lock().expect("component cache");
        cache.entry(key).or_insert_with(|| Arc::new(components(self.g, |edge| reach_ok(rule, edge)))).clone()
    }
}

/// The conditions a dependency must meet to count on a path or in a cycle.
fn reach_ok(rule: &Compiled, edge: &Edge) -> bool {
    (rule.platform == 0 || edge.flags & rule.platform != 0)
        && (rule.types == 0 || edge.flags & rule.types != 0)
        && edge.flags & rule.types_not == 0
}

fn is_ancestor(from: &str, to: &str) -> bool {
    let from_dir = from.rfind('/').map_or("", |at| &from[..at]);
    let to_dir = to.rfind('/').map_or("", |at| &to[..at]);
    from_dir.len() > to_dir.len()
        && from_dir.starts_with(to_dir)
        && (to_dir.is_empty() || from_dir.as_bytes()[to_dir.len()] == b'/')
}

/// Per-thread scratch for one rule.
struct Work {
    cache: HashMap<String, Option<Regex>>,
    errors: Vec<String>,
    /// 0 unknown, 1 matches, 2 does not; only used when `to` holds no `$N`.
    memo: Vec<u8>,
    to: (Option<Regex>, Option<Regex>),
}

impl Work {
    fn resolve(&mut self, pat: &Pat, captures: Option<&Captures>, rule: &str) -> Option<Regex> {
        match pat {
            Pat::None => None,
            Pat::Static(re) => Some(re.clone()),
            Pat::Dynamic(template) => {
                let source = substitute(template, captures);
                if let Some(cached) = self.cache.get(&source) {
                    return cached.clone();
                }
                let compiled = match compile(&source, &format!("rule '{rule}'")) {
                    Ok(re) => Some(re),
                    Err(e) => {
                        self.errors.push(e);
                        None
                    }
                };
                self.cache.insert(source, compiled.clone());
                compiled
            }
        }
    }

    /// Binds the `to` patterns of `rule` to what `from` captured.
    fn bind(&mut self, rule: &Compiled, g: &Graph, from: u32, cond: &Cond) {
        if !rule.to_path.is_dynamic() && !rule.to_path_not.is_dynamic() {
            if self.to.0.is_none() && self.to.1.is_none() {
                self.to = (self.resolve(&rule.to_path, None, ""), self.resolve(&rule.to_path_not, None, ""));
            }
            return;
        }
        let captures = cond.path.as_ref().and_then(|re| re.captures(g.path(from)));
        self.to = (
            self.resolve(&rule.to_path, captures.as_ref(), &rule.cfg.name),
            self.resolve(&rule.to_path_not, captures.as_ref(), &rule.cfg.name),
        );
    }

    fn to_matches(&mut self, g: &Graph, node: u32) -> bool {
        let test = |to: &(Option<Regex>, Option<Regex>)| {
            let path = g.path(node);
            to.0.as_ref().is_none_or(|re| re.is_match(path)) && !to.1.as_ref().is_some_and(|re| re.is_match(path))
        };
        if self.memo.is_empty() {
            return test(&self.to);
        }
        match self.memo[node as usize] {
            1 => true,
            2 => false,
            _ => {
                let result = test(&self.to);
                self.memo[node as usize] = if result { 1 } else { 2 };
                result
            }
        }
    }
}

/// The modules a rule starts from, and a vacuity finding for every
/// alternative of the path that matches no module at all.
fn subjects(sh: &Shared, index: usize, cond: &Cond, orphan: Option<bool>, out: &mut Vec<Violation>) -> Vec<u32> {
    let g = sh.g;
    let check = sh.set.vacuous != Severity::Ignore && sh.set.not_in_allowed != Some(index);
    let mut seen = vec![false; if check { cond.alternatives.len() } else { 0 }];
    let single = seen.len() == 1;
    let mut found = Vec::new();
    for node in 0..g.node_count() as u32 {
        if !g.is_module(node) {
            continue;
        }
        let path = g.path(node);
        let path_hit = cond.path.as_ref().is_none_or(|re| re.is_match(path));
        if path_hit && !single {
            for (flag, (_, re)) in seen.iter_mut().zip(&cond.alternatives) {
                if !*flag && re.is_match(path) {
                    *flag = true;
                }
            }
        } else if path_hit && single {
            seen[0] = true;
        }
        if !path_hit || cond.path_not.as_ref().is_some_and(|re| re.is_match(path)) {
            continue;
        }
        if let Some(want) = orphan {
            let is_orphan = g.out(node).is_empty() && sh.reverse().into(node).is_empty();
            if is_orphan != want {
                continue;
            }
        }
        found.push(node);
    }
    for (flag, (pattern, _)) in seen.iter().zip(&cond.alternatives) {
        if !flag {
            out.push(Violation {
                rule: index,
                kind: VKind::Vacuous,
                from: NONE,
                to: NONE,
                line: 0,
                via: Vec::new(),
                note: pattern.clone(),
            });
        }
    }
    found
}

fn edge_ok(rule: &Compiled, g: &Graph, from: u32, edge: &Edge) -> bool {
    if !reach_ok(rule, edge) {
        return false;
    }
    let cfg = &rule.cfg;
    if cfg.could_not_resolve.is_some_and(|want| (edge.flags & dart::T_UNKNOWN != 0) != want) {
        return false;
    }
    if cfg.dynamic.is_some_and(|want| (edge.flags & dart::T_DEFERRED != 0) != want) {
        return false;
    }
    if cfg.ancestor.is_some_and(|want| is_ancestor(g.path(from), g.path(edge.to)) != want) {
        return false;
    }
    true
}

/// A cycle through the dependency `from` -> `to`, as `[to, ..., from]`.
fn cycle(g: &Graph, rule: &Compiled, of: &[u32], from: u32, to: u32) -> Vec<u32> {
    if from == to {
        return vec![from];
    }
    let component = of[from as usize];
    let mut parent: HashMap<u32, u32> = HashMap::new();
    parent.insert(to, NONE);
    let mut queue = vec![to];
    let mut head = 0;
    'search: while head < queue.len() {
        let node = queue[head];
        head += 1;
        for edge in g.out(node) {
            if !g.is_module(edge.to) || of[edge.to as usize] != component || !reach_ok(rule, edge) {
                continue;
            }
            if parent.contains_key(&edge.to) {
                continue;
            }
            parent.insert(edge.to, node);
            if edge.to == from {
                break 'search;
            }
            queue.push(edge.to);
        }
    }
    let mut path = vec![from];
    let mut at = from;
    while let Some(&previous) = parent.get(&at) {
        if previous == NONE {
            break;
        }
        path.push(previous);
        at = previous;
    }
    path.reverse();
    path
}

fn via_ok(work: &mut Work, rule: &Compiled, g: &Graph, captures: Option<&Captures>, cycle: &[u32]) -> bool {
    let name = &rule.cfg.name;
    if let Some((path, path_not)) = &rule.via {
        if let Some(re) = work.resolve(path, captures, name) {
            if !cycle.iter().any(|&n| re.is_match(g.path(n))) {
                return false;
            }
        }
        if let Some(re) = work.resolve(path_not, captures, name) {
            if !cycle.iter().any(|&n| !re.is_match(g.path(n))) {
                return false;
            }
        }
    }
    if let Some((path, path_not)) = &rule.via_only {
        if let Some(re) = work.resolve(path, captures, name) {
            if !cycle.iter().all(|&n| re.is_match(g.path(n))) {
                return false;
            }
        }
        if let Some(re) = work.resolve(path_not, captures, name) {
            if cycle.iter().any(|&n| re.is_match(g.path(n))) {
                return false;
            }
        }
    }
    true
}

/// Calls `hit` for every dependency of `sources` the rule matches.
fn matching_edges(
    sh: &Shared,
    rule: &Compiled,
    work: &mut Work,
    sources: &[u32],
    mut hit: impl FnMut(u32, usize, &Edge, Vec<u32>),
) {
    let g = sh.g;
    let components = rule.cfg.circular.map(|_| sh.components(rule));
    for &from in sources {
        work.bind(rule, g, from, &rule.from);
        let first = g.offsets[from as usize] as usize;
        for (offset, edge) in g.out(from).iter().enumerate() {
            if !edge_ok(rule, g, from, edge) || !work.to_matches(g, edge.to) {
                continue;
            }
            let mut found = Vec::new();
            if let (Some(want), Some(components)) = (rule.cfg.circular, &components) {
                let of = &components.of;
                let circular = g.is_module(edge.to) && (edge.to == from || of[from as usize] == of[edge.to as usize]);
                if circular != want {
                    continue;
                }
                if circular {
                    found = cycle(g, rule, of, from, edge.to);
                    if rule.via.is_some() || rule.via_only.is_some() {
                        let captures = rule.from.path.as_ref().and_then(|re| re.captures(g.path(from)));
                        if !via_ok(work, rule, g, captures.as_ref(), &found) {
                            continue;
                        }
                    }
                }
            }
            hit(from, first + offset, edge, found);
        }
    }
}

/// Breadth-first search scratch, reused across the roots of one rule.
struct Search {
    stamp: Vec<u32>,
    parent: Vec<u32>,
    queue: Vec<u32>,
    epoch: u32,
}

impl Search {
    fn new(n: usize) -> Search {
        Search { stamp: vec![0; n], parent: vec![NONE; n], queue: Vec::new(), epoch: 0 }
    }

    fn chain(&self, root: u32, last: u32) -> Vec<u32> {
        let mut chain = vec![last];
        let mut at = last;
        while at != root {
            at = self.parent[at as usize];
            chain.push(at);
        }
        chain.reverse();
        chain
    }
}

fn evaluate_rule(sh: &Shared, index: usize, errors: &mut Vec<String>) -> Vec<Violation> {
    let g = sh.g;
    let rule = &sh.set.rules[index];
    let cfg = &rule.cfg;
    let mut out = Vec::new();
    let dynamic = rule.to_path.is_dynamic() || rule.to_path_not.is_dynamic();
    let mut work = Work {
        cache: HashMap::new(),
        errors: Vec::new(),
        memo: if dynamic { Vec::new() } else { vec![0; g.node_count()] },
        to: (None, None),
    };
    let violation = |kind: VKind, from: u32, to: u32, line: u16, via: Vec<u32>, note: String| Violation {
        rule: index,
        kind,
        from,
        to,
        line,
        via,
        note,
    };

    if cfg.kind == RuleKind::Required {
        let module = rule.module.as_ref().expect("required rules have a module");
        let mut search = Search::new(if cfg.reachable == Some(true) { g.node_count() } else { 0 });
        for subject in subjects(sh, index, module, None, &mut out) {
            work.bind(rule, g, subject, module);
            let mut satisfied = false;
            if cfg.reachable == Some(true) {
                search.epoch += 1;
                search.stamp[subject as usize] = search.epoch;
                search.queue.clear();
                search.queue.push(subject);
                let mut head = 0;
                'search: while head < search.queue.len() {
                    let node = search.queue[head];
                    head += 1;
                    for edge in g.out(node) {
                        if !reach_ok(rule, edge) || search.stamp[edge.to as usize] == search.epoch {
                            continue;
                        }
                        search.stamp[edge.to as usize] = search.epoch;
                        if work.to_matches(g, edge.to) {
                            satisfied = true;
                            break 'search;
                        }
                        if g.is_module(edge.to) {
                            search.queue.push(edge.to);
                        }
                    }
                }
            } else {
                for edge in g.out(subject) {
                    if edge_ok(rule, g, subject, edge) && work.to_matches(g, edge.to) {
                        satisfied = true;
                        break;
                    }
                }
            }
            if !satisfied {
                out.push(violation(VKind::Required, subject, NONE, 0, Vec::new(), String::new()));
            }
        }
    } else if cfg.dependents_less_than.is_some() || cfg.dependents_more_than.is_some() {
        let module = rule.module.as_ref().expect("rules on dependents have a module");
        let reverse = sh.reverse();
        let mut dependents: Vec<u32> = Vec::new();
        for subject in subjects(sh, index, module, None, &mut out) {
            dependents.clear();
            dependents.extend(
                reverse.into(subject).iter().copied().filter(|&d| d != subject && rule.from.matches(g.path(d))),
            );
            dependents.sort_unstable();
            dependents.dedup();
            let count = dependents.len() as u32;
            let too_few = cfg.dependents_less_than.is_some_and(|n| count < n);
            let too_many = cfg.dependents_more_than.is_some_and(|n| count > n);
            if too_few || too_many {
                let note = format!("{count} dependent{}", if count == 1 { "" } else { "s" });
                out.push(violation(VKind::Module, subject, NONE, 0, Vec::new(), note));
            }
        }
    } else if cfg.from_orphan == Some(true) {
        for subject in subjects(sh, index, &rule.from, Some(true), &mut out) {
            out.push(violation(VKind::Module, subject, NONE, 0, Vec::new(), "orphan".to_string()));
        }
    } else if cfg.reachable == Some(true) {
        let mut search = Search::new(g.node_count());
        for root in subjects(sh, index, &rule.from, cfg.from_orphan, &mut out) {
            work.bind(rule, g, root, &rule.from);
            search.epoch += 1;
            search.stamp[root as usize] = search.epoch;
            search.queue.clear();
            search.queue.push(root);
            let mut head = 0;
            while head < search.queue.len() {
                let node = search.queue[head];
                head += 1;
                for edge in g.out(node) {
                    if !reach_ok(rule, edge) || search.stamp[edge.to as usize] == search.epoch {
                        continue;
                    }
                    search.stamp[edge.to as usize] = search.epoch;
                    search.parent[edge.to as usize] = node;
                    if work.to_matches(g, edge.to) {
                        // Not searched past: what lies behind a forbidden
                        // module is reached through it.
                        out.push(violation(
                            VKind::Reachable,
                            root,
                            edge.to,
                            edge.line,
                            search.chain(root, node),
                            String::new(),
                        ));
                    } else if g.is_module(edge.to) {
                        search.queue.push(edge.to);
                    }
                }
            }
        }
    } else if cfg.reachable == Some(false) {
        let roots = subjects(sh, index, &rule.from, cfg.from_orphan, &mut out);
        let mut reached = vec![false; g.node_count()];
        let mut queue = roots.clone();
        for &root in &roots {
            reached[root as usize] = true;
        }
        let mut head = 0;
        while head < queue.len() {
            let node = queue[head];
            head += 1;
            for edge in g.out(node) {
                if reach_ok(rule, edge) && !reached[edge.to as usize] {
                    reached[edge.to as usize] = true;
                    if g.is_module(edge.to) {
                        queue.push(edge.to);
                    }
                }
            }
        }
        work.bind(rule, g, 0, &rule.from);
        for node in 0..g.node_count() as u32 {
            if g.is_module(node) && !reached[node as usize] && work.to_matches(g, node) {
                out.push(violation(VKind::Module, node, NONE, 0, Vec::new(), "unreachable".to_string()));
            }
        }
    } else {
        let sources = subjects(sh, index, &rule.from, cfg.from_orphan, &mut out);
        let mut hits = Vec::new();
        matching_edges(sh, rule, &mut work, &sources, |from, _, edge, found| {
            let kind = if found.is_empty() { VKind::Dependency } else { VKind::Cycle };
            hits.push(violation(kind, from, edge.to, edge.line, found, String::new()));
        });
        out.append(&mut hits);
    }
    errors.append(&mut work.errors);
    out
}

/// Reports every dependency of a module that no `allowed` rule matches.
fn evaluate_allowed(sh: &Shared, allowed: &[usize], synthetic: usize, errors: &mut Vec<String>) -> Vec<Violation> {
    let g = sh.g;
    let mut covered = vec![false; g.edges.len()];
    let mut ignored = Vec::new();
    for &index in allowed {
        let rule = &sh.set.rules[index];
        let dynamic = rule.to_path.is_dynamic() || rule.to_path_not.is_dynamic();
        let mut work = Work {
            cache: HashMap::new(),
            errors: Vec::new(),
            memo: if dynamic { Vec::new() } else { vec![0; g.node_count()] },
            to: (None, None),
        };
        let sources = subjects(sh, synthetic, &rule.from, None, &mut ignored);
        matching_edges(sh, rule, &mut work, &sources, |_, at, _, _| covered[at] = true);
        errors.append(&mut work.errors);
    }
    let mut out = Vec::new();
    for from in 0..g.node_count() as u32 {
        if !g.is_module(from) {
            continue;
        }
        let first = g.offsets[from as usize] as usize;
        for (offset, edge) in g.out(from).iter().enumerate() {
            if !covered[first + offset] {
                out.push(Violation {
                    rule: synthetic,
                    kind: VKind::Dependency,
                    from,
                    to: edge.to,
                    line: edge.line,
                    via: Vec::new(),
                    note: String::new(),
                });
            }
        }
    }
    out
}

pub fn evaluate(g: &Graph, set: &RuleSet, jobs: usize) -> Result<Vec<Violation>, String> {
    let sh = Shared { g, set, reverse: OnceLock::new(), components: Mutex::new(HashMap::new()) };
    let todo: Vec<usize> = (0..set.rules.len())
        .filter(|&i| {
            let cfg = &set.rules[i].cfg;
            cfg.kind != RuleKind::Allowed && cfg.severity != Severity::Ignore && set.not_in_allowed != Some(i)
        })
        .collect();
    let next = AtomicUsize::new(0);
    let worker = || {
        let mut found = Vec::new();
        let mut errors = Vec::new();
        loop {
            let at = next.fetch_add(1, Ordering::Relaxed);
            if at >= todo.len() {
                return (found, errors);
            }
            found.append(&mut evaluate_rule(&sh, todo[at], &mut errors));
        }
    };
    let threads = jobs.min(todo.len()).max(1);
    let parts: Vec<(Vec<Violation>, Vec<String>)> = if threads == 1 {
        vec![worker()]
    } else {
        std::thread::scope(|scope| {
            let handles: Vec<_> = (0..threads).map(|_| scope.spawn(&worker)).collect();
            handles.into_iter().map(|h| h.join().expect("rule thread panicked")).collect()
        })
    };
    let mut violations = Vec::new();
    let mut errors = Vec::new();
    for (mut found, mut failed) in parts {
        violations.append(&mut found);
        errors.append(&mut failed);
    }
    if let Some(synthetic) = set.not_in_allowed {
        if set.rules[synthetic].cfg.severity != Severity::Ignore {
            let allowed: Vec<usize> =
                (0..set.rules.len()).filter(|&i| set.rules[i].cfg.kind == RuleKind::Allowed).collect();
            violations.append(&mut evaluate_allowed(&sh, &allowed, synthetic, &mut errors));
        }
    }
    if !errors.is_empty() {
        errors.sort();
        errors.dedup();
        return Err(errors.join("\n"));
    }
    let path = |node: u32| if node == NONE { "" } else { g.path(node) };
    violations.sort_by(|a, b| {
        set.severity(b)
            .cmp(&set.severity(a))
            .then_with(|| set.rules[a.rule].cfg.name.cmp(&set.rules[b.rule].cfg.name))
            .then_with(|| a.rule.cmp(&b.rule))
            .then_with(|| path(a.from).cmp(path(b.from)))
            .then_with(|| path(a.to).cmp(path(b.to)))
            .then_with(|| a.note.cmp(&b.note))
            .then_with(|| a.line.cmp(&b.line))
    });
    // Two directives to one target (an import and an export, say) are one
    // violation: the first line stands for both.
    violations.dedup_by(|b, a| a.rule == b.rule && a.from == b.from && a.to == b.to && a.note == b.note);
    Ok(violations)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn substitutes_groups_escaped() {
        let re = Regex::new("^lib/([^/]+)/(x)?").unwrap();
        let captures = re.captures("lib/a.b/file.dart");
        assert_eq!(substitute("^lib/$1/|$2$|^$0", captures.as_ref()), "^lib/a\\.b/|$|^lib/a\\.b/");
        assert_eq!(substitute("^lib/$1/ $", None), "^lib// $");
    }

    #[test]
    fn ancestors_are_strictly_above() {
        assert!(is_ancestor("lib/a/b/c.dart", "lib/a/x.dart"));
        assert!(is_ancestor("lib/a/c.dart", "main.dart"));
        assert!(!is_ancestor("lib/a/c.dart", "lib/a/d.dart"));
        assert!(!is_ancestor("lib/ab/c.dart", "lib/a/d.dart"));
        assert!(!is_ancestor("lib/a.dart", "lib/a/d.dart"));
    }
}
