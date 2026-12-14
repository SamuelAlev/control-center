//! The dependency graph: interned node paths, eight-byte edges in compressed
//! sparse rows, and the resolution of Dart URIs to nodes.

use crate::config::Options;
use crate::dart::{self, Platforms, RawDep};
use crate::pubspec::{self, Pubspec};
use regex::Regex;
use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicUsize, Ordering};

/// A Dart file that was read.
pub const K_MODULE: u8 = 1;
/// A `dart:` library or a package outside the cruised tree, named by URI.
pub const K_EXTERNAL: u8 = 2;
/// A target that is not on disk.
pub const K_UNRESOLVED: u8 = 4;
/// A file on disk that `doNotFollow` kept from being read.
pub const K_NOT_FOLLOWED: u8 = 8;

pub const NO_PACKAGE: u16 = u16::MAX;

#[derive(Debug, Clone, Copy)]
#[repr(C)]
pub struct Edge {
    pub to: u32,
    pub flags: u16,
    pub line: u16,
}

/// Strings stored back to back in one buffer and looked up through an
/// open-addressing table of ids, so a path costs its bytes plus eight.
#[derive(Default)]
pub struct Interner {
    text: String,
    ends: Vec<u32>,
    table: Vec<u32>,
}

fn hash(bytes: &[u8]) -> u64 {
    const K: u64 = 0x517c_c1b7_2722_0a95;
    let mut h: u64 = 0;
    let mut chunks = bytes.chunks_exact(8);
    for chunk in &mut chunks {
        let word = u64::from_le_bytes(chunk.try_into().unwrap());
        h = (h.rotate_left(5) ^ word).wrapping_mul(K);
    }
    for &b in chunks.remainder() {
        h = (h.rotate_left(5) ^ b as u64).wrapping_mul(K);
    }
    h ^ (h >> 29)
}

impl Interner {
    pub fn get(&self, id: u32) -> &str {
        let start = if id == 0 { 0 } else { self.ends[id as usize - 1] as usize };
        &self.text[start..self.ends[id as usize] as usize]
    }

    pub fn lookup(&self, s: &str) -> Option<u32> {
        if self.table.is_empty() {
            return None;
        }
        let mask = self.table.len() - 1;
        let mut slot = hash(s.as_bytes()) as usize & mask;
        loop {
            match self.table[slot] {
                0 => return None,
                stored if self.get(stored - 1) == s => return Some(stored - 1),
                _ => slot = (slot + 1) & mask,
            }
        }
    }

    /// The id of `s` and whether it was new.
    pub fn intern(&mut self, s: &str) -> (u32, bool) {
        if let Some(id) = self.lookup(s) {
            return (id, false);
        }
        if (self.ends.len() + 1) * 2 > self.table.len() {
            let size = (self.table.len() * 2).max(1024);
            self.table = vec![0; size];
            for id in 0..self.ends.len() as u32 {
                self.place(id);
            }
        }
        let id = self.ends.len() as u32;
        self.text.push_str(s);
        self.ends.push(self.text.len() as u32);
        self.place(id);
        (id, true)
    }

    fn place(&mut self, id: u32) {
        let mask = self.table.len() - 1;
        let mut slot = hash(self.get(id).as_bytes()) as usize & mask;
        while self.table[slot] != 0 {
            slot = (slot + 1) & mask;
        }
        self.table[slot] = id + 1;
    }

    pub fn bytes(&self) -> usize {
        self.text.capacity() + self.ends.capacity() * 4 + self.table.capacity() * 4
    }
}

pub struct Package {
    pub name: String,
    /// Directory relative to the base, with a trailing slash; empty for the base.
    pub root: String,
    pub spec: Pubspec,
}

pub struct Filters {
    pub exclude: Option<Regex>,
    pub exclude_deferred: Option<bool>,
    pub do_not_follow: Option<Regex>,
    pub do_not_follow_types: u16,
    pub include_only: Option<Regex>,
}

/// Joins an array of patterns the way dependency-cruiser does: as alternatives.
pub fn joined(patterns: &[String], what: &str) -> Result<Option<Regex>, String> {
    if patterns.is_empty() {
        return Ok(None);
    }
    compile(&patterns.join("|"), what).map(Some)
}

pub fn compile(pattern: &str, what: &str) -> Result<Regex, String> {
    Regex::new(pattern).map_err(|e| {
        let text = e.to_string();
        let hint = if text.contains("look-around") || text.contains("backreference") {
            "\n  note: this regex engine runs in linear time and has no lookahead or backreferences; \
             use pathNot, or a capture group in 'from' with $1 in 'to'"
        } else {
            ""
        };
        format!("{what}: invalid regular expression: {text}{hint}")
    })
}

impl Filters {
    pub fn new(options: &Options) -> Result<Filters, String> {
        let mut types = 0u16;
        for name in &options.do_not_follow.types {
            types |= dart::type_mask(name).ok_or_else(|| unknown_type("options.doNotFollow", name))?;
        }
        Ok(Filters {
            exclude: joined(&options.exclude.path, "options.exclude")?,
            exclude_deferred: options.exclude.dynamic,
            do_not_follow: joined(&options.do_not_follow.path, "options.doNotFollow")?,
            do_not_follow_types: types,
            include_only: joined(&options.include_only, "options.includeOnly")?,
        })
    }

    fn excluded(&self, path: &str) -> bool {
        self.exclude.as_ref().is_some_and(|re| re.is_match(path))
            || self.include_only.as_ref().is_some_and(|re| !re.is_match(path))
    }
}

pub fn unknown_type(what: &str, name: &str) -> String {
    let known: Vec<&str> = dart::TYPE_NAMES.iter().map(|(n, _)| *n).collect();
    format!("{what}: unknown dependency type \"{name}\" (known: {})", known.join(", "))
}

#[derive(Default)]
pub struct Walked {
    pub files: Vec<String>,
    /// Directories holding a `pubspec.yaml`, with a trailing slash.
    pub package_dirs: Vec<String>,
}

/// Gathers the Dart files under `roots`. Symbolic links and dot-directories
/// are never entered; directories matching `exclude` or `doNotFollow` are
/// pruned at descent.
pub fn walk(base: &Path, roots: &[String], filters: &Filters) -> Result<Walked, String> {
    let mut out = Walked::default();
    let gathered = |path: &str| {
        !filters.excluded(path) && !filters.do_not_follow.as_ref().is_some_and(|re| re.is_match(path))
    };
    let mut pending: Vec<String> = Vec::new();
    for root in roots {
        let rel = normalize(root).ok_or_else(|| format!("{root}: outside the base directory"))?;
        let full = if rel.is_empty() { base.to_path_buf() } else { base.join(&rel) };
        if full.is_dir() {
            pending.push(if rel.is_empty() { String::new() } else { format!("{rel}/") });
        } else if full.is_file() {
            if rel.ends_with(".dart") && gathered(&rel) {
                out.files.push(rel);
            }
        } else {
            return Err(format!("{root}: no such file or directory"));
        }
    }
    let mut path = String::new();
    while let Some(dir) = pending.pop() {
        let full = if dir.is_empty() { base.to_path_buf() } else { base.join(&dir) };
        let Ok(entries) = std::fs::read_dir(&full) else { continue };
        for entry in entries.flatten() {
            let Ok(kind) = entry.file_type() else { continue };
            let name = entry.file_name();
            let Some(name) = name.to_str() else { continue };
            path.clear();
            path.push_str(&dir);
            path.push_str(name);
            if kind.is_dir() {
                if name.starts_with('.') {
                    continue;
                }
                path.push('/');
                let pruned = filters.exclude.as_ref().is_some_and(|re| re.is_match(&path))
                    || filters.do_not_follow.as_ref().is_some_and(|re| re.is_match(&path));
                if !pruned {
                    pending.push(path.clone());
                }
            } else if kind.is_file() {
                if name == "pubspec.yaml" {
                    out.package_dirs.push(dir.clone());
                } else if name.ends_with(".dart") && gathered(&path) {
                    out.files.push(path.clone());
                }
            }
        }
    }
    out.files.sort_unstable();
    out.files.dedup();
    out.package_dirs.sort_unstable();
    Ok(out)
}

/// Collapses `.` and `..`. `None` when the path climbs out of the base.
pub fn normalize(path: &str) -> Option<String> {
    let mut out = String::with_capacity(path.len());
    normalize_into("", path, &mut out).then_some(out)
}

/// Writes `dir` + `rel` into `out`, collapsed. `false` when it leaves the base.
fn normalize_into(dir: &str, rel: &str, out: &mut String) -> bool {
    out.clear();
    out.push_str(dir.trim_end_matches('/'));
    for part in rel.split(['/', '\\']) {
        match part {
            "" | "." => {}
            ".." => match out.rfind('/') {
                Some(at) => out.truncate(at),
                None if !out.is_empty() => out.clear(),
                None => return false,
            },
            part => {
                if !out.is_empty() {
                    out.push('/');
                }
                out.push_str(part);
            }
        }
    }
    true
}

pub struct Graph {
    pub nodes: Interner,
    pub kind: Vec<u8>,
    pub package: Vec<u16>,
    pub packages: Vec<Package>,
    pub platforms: Platforms,
    /// Row `n` of `edges` is `offsets[n]..offsets[n + 1]`.
    pub offsets: Vec<u32>,
    pub edges: Vec<Edge>,
    pub module_count: usize,
    pub warnings: Vec<String>,
}

impl Graph {
    pub fn path(&self, node: u32) -> &str {
        self.nodes.get(node)
    }

    pub fn out(&self, node: u32) -> &[Edge] {
        &self.edges[self.offsets[node as usize] as usize..self.offsets[node as usize + 1] as usize]
    }

    pub fn is_module(&self, node: u32) -> bool {
        self.kind[node as usize] & K_MODULE != 0
    }

    pub fn node_count(&self) -> usize {
        self.kind.len()
    }

    pub fn bytes(&self) -> usize {
        self.nodes.bytes() + self.kind.capacity() + self.package.capacity() * 2 + self.offsets.capacity() * 4 + self.edges.capacity() * 8
    }
}

struct Scanned {
    /// (node, first dependency, dependency count)
    files: Vec<(u32, u32, u32)>,
    deps: Vec<RawDep>,
    arena: Vec<u8>,
    errors: Vec<String>,
}

fn scan_all(base: &Path, nodes: &Interner, batch: &[u32], platforms: &Platforms, jobs: usize) -> Vec<Scanned> {
    const CHUNK: usize = 64;
    let next = AtomicUsize::new(0);
    let worker = || {
        let mut out = Scanned { files: Vec::new(), deps: Vec::new(), arena: Vec::new(), errors: Vec::new() };
        let mut buf = Vec::with_capacity(16 * 1024);
        let mut full = PathBuf::new();
        loop {
            let start = next.fetch_add(CHUNK, Ordering::Relaxed);
            if start >= batch.len() {
                return out;
            }
            for &node in &batch[start..(start + CHUNK).min(batch.len())] {
                full.clear();
                full.push(base);
                full.push(nodes.get(node));
                let first = out.deps.len() as u32;
                if let Err(e) = dart::scan_file(&full, platforms, &mut buf, &mut out.arena, &mut out.deps) {
                    out.errors.push(format!("{}: {e}", nodes.get(node)));
                }
                out.files.push((node, first, out.deps.len() as u32 - first));
            }
        }
    };
    let threads = jobs.min(batch.len().div_ceil(CHUNK)).max(1);
    if threads == 1 {
        return vec![worker()];
    }
    std::thread::scope(|scope| {
        let handles: Vec<_> = (0..threads).map(|_| scope.spawn(&worker)).collect();
        handles.into_iter().map(|h| h.join().expect("scan thread panicked")).collect()
    })
}

struct Builder<'a> {
    base: &'a Path,
    filters: &'a Filters,
    nodes: Interner,
    kind: Vec<u8>,
    package: Vec<u16>,
    packages: Vec<Package>,
    by_name: HashMap<String, u16>,
    by_root: HashMap<String, u16>,
    scratch: String,
    next_batch: Vec<u32>,
}

impl Builder<'_> {
    /// The package owning `path`: the nearest directory above it with a pubspec.
    fn owner(&self, path: &str) -> u16 {
        let mut end = path.len();
        while let Some(at) = path[..end].rfind('/') {
            if let Some(&index) = self.by_root.get(&path[..=at]) {
                return index;
            }
            end = at;
        }
        self.by_root.get("").copied().unwrap_or(NO_PACKAGE)
    }

    fn add(&mut self, path: &str, kind: u8) -> (u32, bool) {
        let (id, new) = self.nodes.intern(path);
        if new {
            let package = if kind & K_EXTERNAL != 0 { NO_PACKAGE } else { self.owner(path) };
            self.kind.push(kind);
            self.package.push(package);
        }
        (id, new)
    }

    /// How the package of the importing file declares `name`.
    fn declared(&self, from_package: u16, name: &str) -> u16 {
        if from_package == NO_PACKAGE {
            return dart::T_PUB;
        }
        match self.packages[from_package as usize].spec.dependency(name) {
            Some(false) => dart::T_PUB,
            Some(true) => dart::T_PUB_DEV,
            None => dart::T_PUB_NO_PKG,
        }
    }

    /// A node for a file path inside the base, read later when it is new.
    fn file_target(&mut self, flags: u16) -> Option<u32> {
        let path = std::mem::take(&mut self.scratch);
        let result = self.file_target_at(&path, flags);
        self.scratch = path;
        result
    }

    fn file_target_at(&mut self, path: &str, flags: u16) -> Option<u32> {
        if let Some(id) = self.nodes.lookup(path) {
            return Some(id);
        }
        if self.filters.excluded(path) {
            return None;
        }
        let kind = if !self.base.join(path).is_file() {
            K_UNRESOLVED
        } else if self.filters.do_not_follow.as_ref().is_some_and(|re| re.is_match(path))
            || flags & self.filters.do_not_follow_types != 0
            || !path.ends_with(".dart")
        {
            K_NOT_FOLLOWED
        } else {
            K_MODULE
        };
        let (id, _) = self.add(path, kind);
        if kind == K_MODULE {
            self.next_batch.push(id);
        }
        Some(id)
    }

    fn external(&mut self, uri: &str, kind: u8) -> Option<u32> {
        if let Some(id) = self.nodes.lookup(uri) {
            return Some(id);
        }
        if self.filters.excluded(uri) {
            return None;
        }
        Some(self.add(uri, kind).0)
    }

    fn resolve(&mut self, from: u32, uri: &str, mut flags: u16) -> Option<Edge> {
        if let Some(deferred) = self.filters.exclude_deferred {
            if (flags & dart::T_DEFERRED != 0) == deferred {
                return None;
            }
        }
        let from_package = self.package[from as usize];
        let to = if uri.starts_with("dart:") {
            flags |= dart::T_CORE;
            self.external(uri, K_EXTERNAL)?
        } else if let Some(rest) = uri.strip_prefix("package:") {
            match rest.split_once('/') {
                None => {
                    flags |= dart::T_UNKNOWN;
                    self.external(uri, K_EXTERNAL | K_UNRESOLVED)?
                }
                Some((name, file)) => match self.by_name.get(name).copied() {
                    Some(target) => {
                        flags |= if target == from_package {
                            dart::T_LOCAL
                        } else {
                            dart::T_WORKSPACE | self.declared(from_package, name)
                        };
                        let lib = format!("{}lib", self.packages[target as usize].root);
                        let mut scratch = std::mem::take(&mut self.scratch);
                        let inside = normalize_into(&lib, file, &mut scratch);
                        self.scratch = scratch;
                        if !inside {
                            flags |= dart::T_UNKNOWN;
                            self.external(uri, K_EXTERNAL | K_UNRESOLVED)?
                        } else {
                            self.file_target(flags)?
                        }
                    }
                    None => {
                        flags |= self.declared(from_package, name);
                        self.external(uri, K_EXTERNAL)?
                    }
                },
            }
        } else if uri.split_once(':').is_some_and(|(scheme, _)| !scheme.contains('/')) || uri.starts_with('/') {
            flags |= dart::T_UNKNOWN;
            self.external(uri, K_EXTERNAL | K_UNRESOLVED)?
        } else {
            let from_path = self.nodes.get(from);
            let dir = from_path.rfind('/').map_or("", |at| &from_path[..at]);
            let mut scratch = std::mem::take(&mut self.scratch);
            let inside = normalize_into(dir, uri, &mut scratch);
            self.scratch = scratch;
            if !inside {
                flags |= dart::T_UNKNOWN;
                self.external(uri, K_EXTERNAL | K_UNRESOLVED)?
            } else {
                let to = self.file_target(flags)?;
                flags |= if self.package[to as usize] == from_package { dart::T_LOCAL } else { dart::T_WORKSPACE };
                to
            }
        };
        if self.kind[to as usize] & K_UNRESOLVED != 0 {
            flags |= dart::T_UNKNOWN;
        }
        Some(Edge { to, flags, line: 0 })
    }
}

/// Finds the packages: every pubspec the walk met, plus the base pubspec and
/// the workspace members it lists when the walk did not start at the base.
fn packages(base: &Path, walked: &Walked, warnings: &mut Vec<String>) -> Vec<Package> {
    let mut dirs: Vec<String> = walked.package_dirs.clone();
    let mut workspace: Vec<String> = Vec::new();
    let mut queue = vec![String::new()];
    while let Some(dir) = queue.pop() {
        let Some(spec) = pubspec::read(&base.join(&dir).join("pubspec.yaml")) else { continue };
        for member in &spec.workspace {
            if let Some(mut member_dir) = normalize(&format!("{dir}{member}")) {
                member_dir.push('/');
                if !workspace.contains(&member_dir) {
                    workspace.push(member_dir.clone());
                    queue.push(member_dir);
                }
            }
        }
        if !dirs.contains(&dir) {
            dirs.push(dir);
        }
    }
    let mut out: Vec<Package> = Vec::new();
    // Workspace members first, then nearer the base first: on a name clash
    // the earlier package keeps the name.
    dirs.sort_by_key(|dir| (!dir.is_empty() && !workspace.contains(dir), dir.matches('/').count(), dir.clone()));
    for dir in dirs {
        let Some(spec) = pubspec::read(&base.join(&dir).join("pubspec.yaml")) else { continue };
        if spec.name.is_empty() {
            continue;
        }
        if out.len() >= NO_PACKAGE as usize {
            warnings.push("more than 65534 packages: the rest are treated as external".to_string());
            break;
        }
        out.push(Package { name: spec.name.clone(), root: dir, spec });
    }
    out
}

pub fn build(
    base: &Path,
    walked: Walked,
    filters: &Filters,
    platforms: Platforms,
    jobs: usize,
) -> Graph {
    let mut warnings = Vec::new();
    let packages = packages(base, &walked, &mut warnings);
    let mut by_name: HashMap<String, u16> = HashMap::new();
    let mut by_root: HashMap<String, u16> = HashMap::new();
    for (index, package) in packages.iter().enumerate() {
        by_root.insert(package.root.clone(), index as u16);
        if let Some(&first) = by_name.get(&package.name) {
            warnings.push(format!(
                "package '{}' is declared in both {}pubspec.yaml and {}pubspec.yaml: 'package:{}/' resolves to the first",
                package.name, packages[first as usize].root, package.root, package.name
            ));
        } else {
            by_name.insert(package.name.clone(), index as u16);
        }
    }
    let mut b = Builder {
        base,
        filters,
        nodes: Interner::default(),
        kind: Vec::with_capacity(walked.files.len() + walked.files.len() / 4),
        package: Vec::with_capacity(walked.files.len() + walked.files.len() / 4),
        packages,
        by_name,
        by_root,
        scratch: String::new(),
        next_batch: Vec::new(),
    };
    let mut batch: Vec<u32> = Vec::with_capacity(walked.files.len());
    for file in &walked.files {
        batch.push(b.add(file, K_MODULE).0);
    }
    drop(walked);

    let mut pairs: Vec<(u32, Edge)> = Vec::new();
    while !batch.is_empty() {
        let scanned = scan_all(base, &b.nodes, &batch, &platforms, jobs);
        for part in scanned {
            warnings.extend(part.errors);
            for &(from, first, count) in &part.files {
                for dep in &part.deps[first as usize..(first + count) as usize] {
                    let bytes = &part.arena[dep.uri_start as usize..(dep.uri_start + dep.uri_len) as usize];
                    let Ok(uri) = std::str::from_utf8(bytes) else { continue };
                    if let Some(mut edge) = b.resolve(from, uri, dep.flags) {
                        edge.line = dep.line;
                        pairs.push((from, edge));
                    }
                }
            }
        }
        batch = std::mem::take(&mut b.next_batch);
    }

    // Counting sort into rows; each row keeps the order of the directives.
    let node_count = b.kind.len();
    let mut offsets = vec![0u32; node_count + 1];
    for (from, _) in &pairs {
        offsets[*from as usize + 1] += 1;
    }
    for n in 0..node_count {
        offsets[n + 1] += offsets[n];
    }
    let mut cursor: Vec<u32> = offsets[..node_count].to_vec();
    let mut edges = vec![Edge { to: 0, flags: 0, line: 0 }; pairs.len()];
    for (from, edge) in pairs {
        let at = &mut cursor[from as usize];
        edges[*at as usize] = edge;
        *at += 1;
    }
    let module_count = b.kind.iter().filter(|k| **k & K_MODULE != 0).count();
    Graph {
        nodes: b.nodes,
        kind: b.kind,
        package: b.package,
        packages: b.packages,
        platforms,
        offsets,
        edges,
        module_count,
        warnings,
    }
}

/// Incoming module edges in compressed sparse rows, built when a rule needs
/// dependents.
pub struct Reverse {
    pub offsets: Vec<u32>,
    pub sources: Vec<u32>,
}

impl Reverse {
    pub fn new(g: &Graph) -> Reverse {
        let n = g.node_count();
        let mut offsets = vec![0u32; n + 1];
        for edge in &g.edges {
            offsets[edge.to as usize + 1] += 1;
        }
        for i in 0..n {
            offsets[i + 1] += offsets[i];
        }
        let mut cursor: Vec<u32> = offsets[..n].to_vec();
        let mut sources = vec![0u32; g.edges.len()];
        for from in 0..n as u32 {
            for edge in g.out(from) {
                let at = &mut cursor[edge.to as usize];
                sources[*at as usize] = from;
                *at += 1;
            }
        }
        Reverse { offsets, sources }
    }

    pub fn into(&self, node: u32) -> &[u32] {
        &self.sources[self.offsets[node as usize] as usize..self.offsets[node as usize + 1] as usize]
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn interner_returns_stable_ids_across_growth() {
        let mut interner = Interner::default();
        let ids: Vec<u32> = (0..5000).map(|n| interner.intern(&format!("lib/src/file_{n}.dart")).0).collect();
        assert_eq!(ids, (0..5000).collect::<Vec<u32>>());
        for n in (0..5000).step_by(37) {
            let path = format!("lib/src/file_{n}.dart");
            assert_eq!(interner.lookup(&path), Some(n));
            assert_eq!(interner.get(n), path);
            assert_eq!(interner.intern(&path), (n, false));
        }
        assert_eq!(interner.lookup("lib/src/missing.dart"), None);
        assert_eq!(interner.intern(""), (5000, true));
        assert_eq!(interner.get(5000), "");
    }

    #[test]
    fn normalize_collapses_and_refuses_escapes() {
        assert_eq!(normalize("./lib//a/../b.dart").as_deref(), Some("lib/b.dart"));
        assert_eq!(normalize(".").as_deref(), Some(""));
        assert_eq!(normalize("../x"), None);
        let mut out = String::new();
        assert!(normalize_into("lib/a", "../b/c.dart", &mut out));
        assert_eq!(out, "lib/b/c.dart");
        assert!(normalize_into("lib", "../main.dart", &mut out));
        assert_eq!(out, "main.dart");
        assert!(!normalize_into("lib", "../../main.dart", &mut out));
        assert!(normalize_into("", "a.dart", &mut out));
        assert_eq!(out, "a.dart");
    }

    #[test]
    fn edges_stay_eight_bytes() {
        assert_eq!(std::mem::size_of::<Edge>(), 8);
    }
}
