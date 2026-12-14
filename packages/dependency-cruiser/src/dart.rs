//! Extracts `import`, `export` and `part` directives from Dart source.
//!
//! Directives can only appear before the first declaration, so the scanner
//! reads the head of a file and stops at the first token that is neither a
//! directive, an annotation nor a comment. Most files give up their whole
//! import list in the first few kilobytes; the rest is never read.

use std::fs::File;
use std::io::Read;
use std::path::Path;

pub const T_IMPORT: u16 = 1 << 0;
pub const T_EXPORT: u16 = 1 << 1;
pub const T_PART: u16 = 1 << 2;
pub const T_DEFERRED: u16 = 1 << 3;
pub const T_CONDITIONAL: u16 = 1 << 4;
pub const T_CORE: u16 = 1 << 5;
pub const T_LOCAL: u16 = 1 << 6;
pub const T_WORKSPACE: u16 = 1 << 7;
pub const T_PUB: u16 = 1 << 8;
pub const T_PUB_DEV: u16 = 1 << 9;
pub const T_PUB_NO_PKG: u16 = 1 << 10;
pub const T_UNKNOWN: u16 = 1 << 11;
/// Four bits, one per configured platform: the dependency is compiled there.
pub const PLATFORM_SHIFT: u16 = 12;

pub const TYPE_NAMES: [(&str, u16); 12] = [
    ("import", T_IMPORT),
    ("export", T_EXPORT),
    ("part", T_PART),
    ("deferred", T_DEFERRED),
    ("conditional", T_CONDITIONAL),
    ("core", T_CORE),
    ("local", T_LOCAL),
    ("workspace", T_WORKSPACE),
    ("pub", T_PUB),
    ("pub-dev", T_PUB_DEV),
    ("pub-no-pkg", T_PUB_NO_PKG),
    ("unknown", T_UNKNOWN),
];

pub fn type_mask(name: &str) -> Option<u16> {
    TYPE_NAMES.iter().find(|(n, _)| *n == name).map(|(_, mask)| *mask)
}

/// Which `dart.library.*` conditions hold on which platform.
#[derive(Debug, Clone, Default)]
pub struct Platforms {
    pub names: Vec<String>,
    conditions: Vec<(String, u16)>,
}

impl Platforms {
    pub fn new(platforms: &[(String, Vec<String>)]) -> Platforms {
        let mut out = Platforms::default();
        for (index, (name, conditions)) in platforms.iter().enumerate() {
            out.names.push(name.clone());
            for condition in conditions {
                match out.conditions.iter_mut().find(|(c, _)| c == condition) {
                    Some(entry) => entry.1 |= 1 << index,
                    None => out.conditions.push((condition.clone(), 1 << index)),
                }
            }
        }
        out
    }

    pub fn all(&self) -> u16 {
        (1u16 << self.names.len()) - 1
    }

    /// The edge flag of platform `name`.
    pub fn flag(&self, name: &str) -> Option<u16> {
        self.names.iter().position(|n| n == name).map(|i| 1 << (PLATFORM_SHIFT + i as u16))
    }

    /// Platforms on which the condition between the parentheses of
    /// `if (...)` holds. An unknown condition holds nowhere.
    fn holds(&self, condition: &[u8]) -> u16 {
        let text: Vec<u8> = condition.iter().copied().filter(|b| !b.is_ascii_whitespace()).collect();
        let (name, value) = match text.windows(2).position(|w| w == b"==") {
            Some(at) => (&text[..at], &text[at + 2..]),
            None => (&text[..], &b"true"[..]),
        };
        let value: Vec<u8> = value.iter().copied().filter(|b| *b != b'\'' && *b != b'"').collect();
        if value != b"true" {
            return 0;
        }
        self.conditions.iter().find(|(c, _)| c.as_bytes() == name).map(|(_, mask)| *mask).unwrap_or(0)
    }
}

/// One directive target, its URI stored as a span of the scan arena.
#[derive(Debug, Clone, Copy)]
pub struct RawDep {
    pub uri_start: u32,
    pub uri_len: u32,
    pub flags: u16,
    pub line: u16,
}

struct Scanner<'a> {
    s: &'a [u8],
    i: usize,
    line: u32,
}

fn is_ident_start(b: u8) -> bool {
    b.is_ascii_alphabetic() || b == b'_' || b == b'$'
}

fn is_ident(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b == b'$'
}

impl<'a> Scanner<'a> {
    fn peek(&self) -> Option<u8> {
        self.s.get(self.i).copied()
    }

    /// Skips whitespace and comments. Block comments nest in Dart.
    fn trivia(&mut self) {
        let s = self.s;
        while self.i < s.len() {
            match s[self.i] {
                b'\n' => {
                    self.line += 1;
                    self.i += 1;
                }
                b' ' | b'\t' | b'\r' | 0x0C => self.i += 1,
                b'/' => match s.get(self.i + 1) {
                    Some(b'/') => {
                        while self.i < s.len() && s[self.i] != b'\n' {
                            self.i += 1;
                        }
                    }
                    Some(b'*') => {
                        self.i += 2;
                        let mut depth = 1;
                        while depth > 0 {
                            if self.i + 1 >= s.len() {
                                self.i = s.len();
                                return;
                            }
                            match (s[self.i], s[self.i + 1]) {
                                (b'/', b'*') => {
                                    depth += 1;
                                    self.i += 2;
                                }
                                (b'*', b'/') => {
                                    depth -= 1;
                                    self.i += 2;
                                }
                                (b'\n', _) => {
                                    self.line += 1;
                                    self.i += 1;
                                }
                                _ => self.i += 1,
                            }
                        }
                    }
                    // A lone slash is not trivia; a slash at the very end of
                    // the buffer may be the start of a comment cut in half.
                    None => {
                        self.i = s.len();
                        return;
                    }
                    Some(_) => return,
                },
                _ => return,
            }
        }
    }

    fn ident(&mut self) -> &'a [u8] {
        let start = self.i;
        while self.i < self.s.len() && is_ident(self.s[self.i]) {
            self.i += 1;
        }
        &self.s[start..self.i]
    }

    /// The identifier at the cursor, without moving past it.
    fn peek_ident(&self) -> &'a [u8] {
        let mut end = self.i;
        while end < self.s.len() && is_ident(self.s[end]) {
            end += 1;
        }
        &self.s[self.i..end]
    }

    fn at_string(&self) -> bool {
        match self.peek() {
            Some(b'\'' | b'"') => true,
            Some(b'r') => matches!(self.s.get(self.i + 1), Some(b'\'' | b'"')),
            _ => false,
        }
    }

    /// Skips one string literal, appending its text to `out` when given.
    fn string(&mut self, mut out: Option<&mut Vec<u8>>) {
        let s = self.s;
        let raw = s[self.i] == b'r';
        if raw {
            self.i += 1;
        }
        let quote = s[self.i];
        let triple = s.get(self.i + 1) == Some(&quote) && s.get(self.i + 2) == Some(&quote);
        self.i += if triple { 3 } else { 1 };
        while self.i < s.len() {
            let b = s[self.i];
            if b == quote {
                if !triple {
                    self.i += 1;
                    return;
                }
                if s.get(self.i + 1) == Some(&quote) && s.get(self.i + 2) == Some(&quote) {
                    self.i += 3;
                    return;
                }
            }
            if b == b'\\' && !raw && self.i + 1 < s.len() {
                self.i += 1;
            } else if b == b'\n' {
                if !triple {
                    return;
                }
                self.line += 1;
            }
            if let Some(out) = out.as_deref_mut() {
                out.push(s[self.i]);
            }
            self.i += 1;
        }
    }

    /// Skips a parenthesised group, returning the text between the parens.
    fn parens(&mut self) -> &'a [u8] {
        let start = self.i + 1;
        let mut depth = 0usize;
        while self.i < self.s.len() {
            self.trivia();
            if self.i >= self.s.len() {
                break;
            }
            if self.at_string() && !is_ident(self.s[self.i.saturating_sub(1)]) {
                self.string(None);
                continue;
            }
            match self.s[self.i] {
                b'(' | b'[' | b'{' => depth += 1,
                b')' | b']' | b'}' => {
                    depth = depth.saturating_sub(1);
                    if depth == 0 {
                        let inner = &self.s[start..self.i];
                        self.i += 1;
                        return inner;
                    }
                }
                _ => {}
            }
            self.i += 1;
        }
        &self.s[start.min(self.s.len())..]
    }

    fn skip_statement(&mut self) {
        while self.i < self.s.len() {
            self.trivia();
            match self.peek() {
                None => return,
                Some(b';') => {
                    self.i += 1;
                    return;
                }
                Some(_) if self.at_string() => self.string(None),
                Some(_) => self.i += 1,
            }
        }
    }

    /// Reads adjacent string literals as one URI into the arena.
    fn uri(&mut self, arena: &mut Vec<u8>) -> Option<(u32, u32)> {
        self.trivia();
        if !self.at_string() {
            return None;
        }
        let start = arena.len();
        while self.i < self.s.len() && self.at_string() {
            self.string(Some(arena));
            self.trivia();
        }
        Some((start as u32, (arena.len() - start) as u32))
    }

    fn directive(&mut self, kind: u16, line: u32, platforms: &Platforms, arena: &mut Vec<u8>, out: &mut Vec<RawDep>) {
        let Some(default) = self.uri(arena) else {
            self.skip_statement();
            return;
        };
        let mut flags = kind;
        let mut branches: Vec<((u32, u32), u16)> = Vec::new();
        while self.i < self.s.len() {
            self.trivia();
            match self.peek() {
                None => break,
                Some(b';') => {
                    self.i += 1;
                    break;
                }
                // A directive never holds a block: the source is malformed.
                Some(b'{') => break,
                Some(b) if is_ident_start(b) => match self.ident() {
                    b"if" => {
                        self.trivia();
                        if self.peek() != Some(b'(') {
                            continue;
                        }
                        let condition = self.parens();
                        let holds = platforms.holds(condition);
                        if let Some(uri) = self.uri(arena) {
                            branches.push((uri, holds));
                        }
                    }
                    b"deferred" => flags |= T_DEFERRED,
                    _ => {}
                },
                Some(_) => self.i += 1,
            }
        }
        let line = line.min(u16::MAX as u32) as u16;
        let all = platforms.all();
        if branches.is_empty() {
            out.push(RawDep {
                uri_start: default.0,
                uri_len: default.1,
                flags: flags | (all << PLATFORM_SHIFT),
                line,
            });
            return;
        }
        // The first branch whose condition holds on a platform is the one
        // compiled there; the default covers the platforms no branch claims.
        flags |= T_CONDITIONAL;
        let mut unclaimed = all;
        let mut active = Vec::with_capacity(branches.len());
        for (_, holds) in &branches {
            active.push(holds & unclaimed);
            unclaimed &= !holds;
        }
        out.push(RawDep {
            uri_start: default.0,
            uri_len: default.1,
            flags: flags | (unclaimed << PLATFORM_SHIFT),
            line,
        });
        for ((uri, _), on) in branches.iter().zip(active) {
            out.push(RawDep { uri_start: uri.0, uri_len: uri.1, flags: flags | (on << PLATFORM_SHIFT), line });
        }
    }
}

/// Scans `buf`. Returns `false` when the directive section may continue past
/// the end of a buffer that is not the whole file; the caller reads more and
/// scans again.
pub fn scan(buf: &[u8], whole_file: bool, platforms: &Platforms, arena: &mut Vec<u8>, out: &mut Vec<RawDep>) -> bool {
    let mut sc = Scanner { s: buf, i: 0, line: 1 };
    if buf.starts_with(&[0xEF, 0xBB, 0xBF]) {
        sc.i = 3;
    }
    if buf[sc.i..].starts_with(b"#!") {
        while sc.i < buf.len() && buf[sc.i] != b'\n' {
            sc.i += 1;
        }
    }
    loop {
        sc.trivia();
        let Some(b) = sc.peek() else { break };
        if b == b'@' {
            sc.i += 1;
            while sc.i < buf.len() && (is_ident(buf[sc.i]) || buf[sc.i] == b'.') {
                sc.i += 1;
            }
            sc.trivia();
            if sc.peek() == Some(b'(') {
                sc.parens();
            }
            continue;
        }
        if !is_ident_start(b) {
            break;
        }
        let line = sc.line;
        let word = sc.ident();
        if sc.i >= buf.len() {
            // The word may be cut in half by the end of the buffer.
            break;
        }
        match word {
            b"library" => sc.skip_statement(),
            b"import" => sc.directive(T_IMPORT, line, platforms, arena, out),
            b"export" => sc.directive(T_EXPORT, line, platforms, arena, out),
            b"part" => {
                sc.trivia();
                if sc.peek_ident() == b"of" {
                    sc.skip_statement();
                } else {
                    sc.directive(T_PART, line, platforms, arena, out);
                }
            }
            b"augment" => {}
            _ => {
                // The first declaration: nothing after it is a directive.
                return true;
            }
        }
    }
    whole_file || sc.i < buf.len()
}

const FIRST_READ: usize = 8 * 1024;

/// Reads as much of `path` as its directives need and scans them. `buf` is
/// scratch space reused across files.
pub fn scan_file(
    path: &Path,
    platforms: &Platforms,
    buf: &mut Vec<u8>,
    arena: &mut Vec<u8>,
    out: &mut Vec<RawDep>,
) -> std::io::Result<()> {
    let mut file = File::open(path)?;
    buf.clear();
    let arena_mark = arena.len();
    let out_mark = out.len();
    let mut want = FIRST_READ;
    loop {
        let old = buf.len();
        buf.resize(old + want, 0);
        let mut filled = old;
        while filled < buf.len() {
            let n = file.read(&mut buf[filled..])?;
            if n == 0 {
                break;
            }
            filled += n;
        }
        let whole_file = filled < buf.len();
        buf.truncate(filled);
        arena.truncate(arena_mark);
        out.truncate(out_mark);
        if scan(buf, whole_file, platforms, arena, out) {
            return Ok(());
        }
        want = buf.len() * 3;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn platforms() -> Platforms {
        Platforms::new(&crate::config::Options::default().platforms)
    }

    fn deps(source: &str) -> Vec<(String, u16, u16)> {
        let mut arena = Vec::new();
        let mut out = Vec::new();
        assert!(scan(source.as_bytes(), true, &platforms(), &mut arena, &mut out));
        out.iter()
            .map(|d| {
                let uri = &arena[d.uri_start as usize..(d.uri_start + d.uri_len) as usize];
                (String::from_utf8(uri.to_vec()).unwrap(), d.flags, d.line)
            })
            .collect()
    }

    const WEB: u16 = 1 << PLATFORM_SHIFT;
    const VM: u16 = 2 << PLATFORM_SHIFT;

    #[test]
    fn reads_plain_directives_with_lines() {
        let found = deps(
            "#!/usr/bin/env dart\n// import 'no.dart';\n/* import 'no2.dart'; /* nested */ still */\n\
             @TestOn('vm')\nlibrary foo.bar;\n\nimport 'dart:io';\nimport \"package:a/a.dart\" as a show B, C;\n\
             export 'src/x.dart' hide Y;\npart 'x.g.dart';\n\nclass A { String s = \"import 'late.dart';\"; }\n\
             import 'after_declaration.dart';\n",
        );
        let uris: Vec<&str> = found.iter().map(|d| d.0.as_str()).collect();
        assert_eq!(uris, ["dart:io", "package:a/a.dart", "src/x.dart", "x.g.dart"]);
        assert_eq!(found[0].1, T_IMPORT | WEB | VM);
        assert_eq!(found[0].2, 7);
        assert_eq!(found[2].1, T_EXPORT | WEB | VM);
        assert_eq!(found[3].1, T_PART | WEB | VM);
        assert_eq!(found[3].2, 10);
    }

    #[test]
    fn reads_conditional_and_deferred_imports() {
        let found = deps(
            "import 'stub.dart'\n    if (dart.library.io) 'io.dart'\n    if (dart.library.js_interop) 'web.dart';\n\
             import 'big.dart' deferred as big;\n\
             export 'a.dart' if (dart.library.html == 'true') 'b.dart' if (my.flag) 'c.dart';\n",
        );
        assert_eq!(found[0], ("stub.dart".into(), T_IMPORT | T_CONDITIONAL, 1));
        assert_eq!(found[1], ("io.dart".into(), T_IMPORT | T_CONDITIONAL | VM, 1));
        assert_eq!(found[2], ("web.dart".into(), T_IMPORT | T_CONDITIONAL | WEB, 1));
        assert_eq!(found[3], ("big.dart".into(), T_IMPORT | T_DEFERRED | WEB | VM, 4));
        assert_eq!(found[4], ("a.dart".into(), T_EXPORT | T_CONDITIONAL | VM, 5));
        assert_eq!(found[5], ("b.dart".into(), T_EXPORT | T_CONDITIONAL | WEB, 5));
        assert_eq!(found[6], ("c.dart".into(), T_EXPORT | T_CONDITIONAL, 5));
    }

    #[test]
    fn handles_part_of_raw_strings_and_annotations() {
        let found = deps(
            "part of 'lib.dart';\n@JS('a.b') @Deprecated(\"x ) y\")\nimport r'raw.dart';\nimport 'a' 'b.dart';\n\
             import '''triple.dart''';\nvoid main() {}\n",
        );
        let uris: Vec<&str> = found.iter().map(|d| d.0.as_str()).collect();
        assert_eq!(uris, ["raw.dart", "ab.dart", "triple.dart"]);
        assert!(deps("part of some.library;\nimport 'x.dart';").len() == 1);
        assert!(deps("").is_empty());
        assert!(deps("// only a comment").is_empty());
    }

    #[test]
    fn asks_for_more_when_the_buffer_ends_inside_the_directives() {
        let source = "import 'a.dart';\nimport 'b.dart';\n\nvoid main() {}\n";
        let p = platforms();
        for cut in 0..source.len() {
            let mut arena = Vec::new();
            let mut out = Vec::new();
            let done = scan(&source.as_bytes()[..cut], false, &p, &mut arena, &mut out);
            let complete = cut >= source.find("void main").unwrap() + "void ".len();
            assert_eq!(done, complete, "cut at {cut}");
            if done {
                assert_eq!(out.len(), 2);
            }
        }
    }

    #[test]
    fn scan_file_reads_past_the_first_chunk() {
        let dir = std::env::temp_dir().join(format!("depcruise-scan-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let path = dir.join("big.dart");
        let mut source = String::from("// header\n");
        for n in 0..900 {
            source.push_str(&format!("import 'package:pkg/file_number_{n}.dart';\n"));
        }
        source.push_str("void main() {}\n");
        assert!(source.len() > FIRST_READ * 4);
        std::fs::write(&path, &source).unwrap();
        let (mut buf, mut arena, mut out) = (Vec::new(), Vec::new(), Vec::new());
        scan_file(&path, &platforms(), &mut buf, &mut arena, &mut out).unwrap();
        assert_eq!(out.len(), 900);
        assert_eq!(out[899].line, 901);
        std::fs::remove_dir_all(&dir).unwrap();
    }
}
