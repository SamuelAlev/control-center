#!/usr/bin/env python3
"""Writes a GitHub Release body from the version's blog post.

The release's notes are its post, docs/src/content/blog/v<x>-<y>-<z>.mdx (the
same file the site, the update feeds and the app's "What's new" dialog read):
a logo header, the post's title and lead paragraph, then its sections. The
install text make_release.sh composes follows, folded under one disclosure.

Usage: gen_release_notes.py <version> --ref <commit> [--repo <owner/name>]
                            [--install <file>] [--output <file>]

Standard library only, and no network: the release job's egress is blocked.
A release without a post is refused, as gen_appcast.sh refuses it.
"""

import argparse
import datetime
import pathlib
import re
import sys

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
BLOG_DIR = REPO_ROOT / "docs/src/content/blog"
SITE = "https://usectrl.dev"
# The app icon, served from the release's own commit so a published body never
# changes under a later logo update.
LOGO_PATH = "linux/icons/hicolor/256x256/apps/control_center.png"
# First line of every generated body: tells a generated body from an older one.
MARKER = "<!-- release-notes: generated from the blog post -->"
# GitHub rejects a longer release body.
MAX_BODY_CHARS = 125000

FENCE = re.compile(r"^\s*(```|~~~)")
# A line that is only an MDX component (`<PipelineViz … />`), an import or an
# export: it renders on the site and means nothing on GitHub.
MDX_ONLY = re.compile(r"^\s*(</?[A-Z][\w.]*[^>]*>\s*)+$|^(import|export)\s")
# What the rules above do not cover: a component spread over several lines or
# set inside a sentence, and an image whose file lives in the docs tree.
UNTRANSLATED = re.compile(r"<[A-Z]|^\s*/>|!\[[^\]]*\]\((?!https?://)")
RELATIVE_LINK = re.compile(r"(\]\()(/[^)\s]*)")
# GitHub turns `@name` into a mention and `#12` into an issue link wherever
# they appear in a release body. The posts mean neither.
MENTION = re.compile(r"(?<![\w/.])@(?=[A-Za-z0-9])")
ISSUE = re.compile(r"(?<![\w/&])#(?=\d)")


def die(message):
    sys.exit(f"gen_release_notes: {message}")


def post_slug(version):
    return "v" + version.replace(".", "-")


def read_post(version):
    """Returns (frontmatter dict, body) of the version's post."""
    path = BLOG_DIR / f"{post_slug(version)}.mdx"
    if not path.is_file():
        die(f"no release notes {path.relative_to(REPO_ROOT)}")
    text = path.read_text(encoding="utf-8")
    match = re.match(r"---\n(.*?)\n---\n?(.*)", text, re.S)
    if not match:
        die(f"{path.name} has no frontmatter")
    meta = {}
    for line in match.group(1).splitlines():
        key, sep, value = line.partition(":")
        if not sep or not key.strip() or key.startswith((" ", "#")):
            continue
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "\"'":
            quote, value = value[0], value[1:-1]
            if quote == '"':
                value = value.replace('\\"', '"').replace("\\\\", "\\")
        meta[key.strip()] = value
    for key in ("title", "description", "date", "version"):
        if not meta.get(key):
            die(f"{path.name} has no `{key}` in its frontmatter")
    if meta["version"] != f"v{version}":
        die(f"{path.name} is for {meta['version']}, not v{version}")
    return meta, match.group(2)


def _neutralize(text):
    """Applies the link and autolink fixes outside inline code."""
    parts = re.split(r"(`+[^`]*`+)", text)
    for i in range(0, len(parts), 2):
        part = RELATIVE_LINK.sub(lambda m: m.group(1) + SITE + m.group(2), parts[i])
        part = MENTION.sub("@<!-- -->", part)
        parts[i] = ISSUE.sub("#<!-- -->", part)
    return "".join(parts)


def github_markdown(body):
    """The post's MDX body as Markdown GitHub renders as written."""
    out = []
    fenced = False
    for line in body.splitlines():
        if FENCE.match(line):
            fenced = not fenced
            out.append(line)
        elif fenced:
            out.append(line)
        elif not MDX_ONLY.match(line):
            if UNTRANSLATED.search(line):
                die(f"cannot turn this line of the post into GitHub Markdown: {line.strip()[:80]}")
            out.append(_neutralize(line))
    return re.sub(r"\n{3,}", "\n\n", "\n".join(out)).strip()


def html(text):
    return text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace('"', "&quot;")


def display_date(iso):
    day = datetime.date.fromisoformat(iso)
    return f"{day.strftime('%b')} {day.day}, {day.year}"


def logo_header(repo, ref):
    """The centered logo every release body opens with."""
    src = f"https://raw.githubusercontent.com/{repo}/{ref}/{LOGO_PATH}"
    return (
        f'<p align="center"><img src="{src}" width="96" height="96" '
        'alt="Control Center logo" /></p>'
    )


def render(version, repo, ref, install=None):
    meta, body = read_post(version)
    post_url = f"{SITE}/blog/{post_slug(version)}/"
    byline = [display_date(meta["date"])]
    if meta.get("tag"):
        byline.append(html(meta["tag"]))
    byline.append(f'<a href="{post_url}">Read it on the blog</a>')
    parts = [
        MARKER,
        logo_header(repo, ref),
        f'<h2 align="center">{html(meta["title"])}</h2>',
        f'<p align="center">{" · ".join(byline)}</p>',
        _neutralize(meta["description"]),
        github_markdown(body),
    ]
    if install and install.strip():
        parts += [
            "---",
            "<details>\n<summary><strong>Downloads, self-hosting and verifying a download</strong></summary>",
            install.strip(),
            "</details>",
        ]
    notes = "\n\n".join(parts) + "\n"
    if len(notes) > MAX_BODY_CHARS:
        die(f"the notes are {len(notes)} characters; GitHub accepts {MAX_BODY_CHARS}")
    return notes


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("version", help="the release version, without its v prefix")
    parser.add_argument("--ref", required=True, help="commit the logo is read from")
    parser.add_argument("--repo", default="SamuelAlev/control-center")
    parser.add_argument("--install", type=pathlib.Path, help="Markdown file placed under the notes")
    parser.add_argument("--output", type=pathlib.Path, help="defaults to stdout")
    args = parser.parse_args()

    if not re.fullmatch(r"[0-9a-f]{7,64}", args.ref):
        die(f"--ref must be a commit id, got '{args.ref}'")
    if not (REPO_ROOT / LOGO_PATH).is_file():
        die(f"the logo {LOGO_PATH} is gone; update LOGO_PATH")
    install = args.install.read_text(encoding="utf-8") if args.install else None
    notes = render(args.version.removeprefix("v"), args.repo, args.ref, install)
    if args.output:
        args.output.write_text(notes, encoding="utf-8")
    else:
        sys.stdout.write(notes)


if __name__ == "__main__":
    main()
