//! Reads the three things a cruise needs from a `pubspec.yaml`: the package
//! name, the declared dependencies and the workspace members.

use std::path::Path;

#[derive(Debug, Default, Clone)]
pub struct Pubspec {
    pub name: String,
    /// (package, declared only under `dev_dependencies`), sorted by package.
    deps: Vec<(String, bool)>,
    pub workspace: Vec<String>,
}

impl Pubspec {
    /// `Some(true)` for a dev dependency, `Some(false)` for a regular one.
    pub fn dependency(&self, name: &str) -> Option<bool> {
        self.deps.binary_search_by(|(n, _)| n.as_str().cmp(name)).ok().map(|i| self.deps[i].1)
    }
}

fn unquote(value: &str) -> &str {
    let value = value.trim();
    let value = match value.find(" #") {
        Some(at) => value[..at].trim_end(),
        None => value,
    };
    value.trim_matches(|c| c == '"' || c == '\'')
}

pub fn parse(text: &str) -> Pubspec {
    let mut out = Pubspec::default();
    let mut section = "";
    let mut child_indent: Option<usize> = None;
    for line in text.lines() {
        let trimmed = line.trim_start();
        if trimmed.is_empty() || trimmed.starts_with('#') {
            continue;
        }
        let indent = line.len() - trimmed.len();
        if indent == 0 {
            child_indent = None;
            match trimmed.split_once(':') {
                Some((key, value)) => {
                    section = key.trim();
                    if section == "name" {
                        out.name = unquote(value).to_string();
                    }
                }
                None => section = "",
            }
            continue;
        }
        match section {
            "dependencies" | "dev_dependencies" | "dependency_overrides" => {
                if indent != *child_indent.get_or_insert(indent) {
                    continue;
                }
                let Some((key, _)) = trimmed.split_once(':') else { continue };
                let key = key.trim();
                if key.is_empty() || key.starts_with('-') {
                    continue;
                }
                let dev = section == "dev_dependencies";
                match out.deps.iter_mut().find(|(n, _)| n == key) {
                    Some(entry) => entry.1 &= dev,
                    None => out.deps.push((key.to_string(), dev)),
                }
            }
            "workspace" => {
                if let Some(member) = trimmed.strip_prefix('-') {
                    let member = unquote(member);
                    if !member.is_empty() {
                        out.workspace.push(format!("{}/", member.trim_end_matches('/')));
                    }
                }
            }
            _ => {}
        }
    }
    out.deps.sort();
    out
}

pub fn read(path: &Path) -> Option<Pubspec> {
    std::fs::read_to_string(path).ok().map(|text| parse(&text))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_name_dependencies_and_workspace() {
        let spec = parse(
            "name: control_center  # the app\nversion: 1.0.0\n\nworkspace:\n  - packages/cc_ui\n  - \"apps/cc_server/\"\n\n\
             dependencies:\n  flutter:\n    sdk: flutter\n  # a comment\n  drift: ^2.0.0\n  both: 1.0.0\n\n\
             dev_dependencies:\n  test: any\n  both: 1.0.0\n\ndependency_overrides:\n  pinned:\n    path: ../pinned\n\n\
             flutter:\n  uses-material-design: true\n",
        );
        assert_eq!(spec.name, "control_center");
        assert_eq!(spec.workspace, ["packages/cc_ui/", "apps/cc_server/"]);
        assert_eq!(spec.dependency("flutter"), Some(false));
        assert_eq!(spec.dependency("drift"), Some(false));
        assert_eq!(spec.dependency("test"), Some(true));
        assert_eq!(spec.dependency("both"), Some(false));
        assert_eq!(spec.dependency("pinned"), Some(false));
        assert_eq!(spec.dependency("sdk"), None);
        assert_eq!(spec.dependency("uses-material-design"), None);
    }
}
