// The blog: every entry is an MDX file in `src/content/blog/`. A post whose
// frontmatter has a `version` is that version's release notes: its file name
// must be the version with dashes (`v0-0-16.mdx`), because the update feed and
// the release tooling derive the URL from the version, and its `## New`,
// `## Improved`, `## Fixed` and `## Platform notes` sections are what the app's
// "What's new" dialog shows. Pure module: the collection entries are passed
// in, so the pages, the feeds and the tests share it.

/** What a post contributes: its frontmatter and its raw MDX body. */
export interface BlogPostSource {
  /** File name without extension; the post's URL segment. */
  id: string;
  title: string;
  description: string;
  date: Date;
  /** Shown as the entry's chip, e.g. "Idea", "Engineering". */
  category: string;
  /** Set on release notes only, with its `v` prefix: `v0.0.16`. */
  version?: string;
  /** A release's kind, e.g. "Patch release". */
  tag?: string;
  /** The MDX source below the frontmatter. */
  body: string;
}

export type ChangeType = 'new' | 'improved' | 'fixed';

export interface ChangeGroup {
  type: ChangeType;
  /** One Markdown line per change. */
  items: string[];
}

export interface ReleaseNotes {
  version: string;
  tag?: string;
  changes: ChangeGroup[];
  /** The "Platform notes" paragraph, as Markdown. */
  note?: string;
}

interface BlogEntryBase {
  /** URL segment under `/blog/`. */
  slug: string;
  title: string;
  /** One paragraph: the index summary, meta description and feed text. */
  description: string;
  /** ISO-8601 day, for sorting, `<time>` and the feed. */
  isoDate: string;
  /** Human-readable date, `Dec 2, 2026`: the app parses this format. */
  date: string;
  /** Short chip text: the version for a release, the category for a post. */
  label: string;
}

export type BlogEntry =
  | (BlogEntryBase & { kind: 'release'; release: ReleaseNotes })
  | (BlogEntryBase & { kind: 'post' });

export type ReleaseEntry = Extract<BlogEntry, { kind: 'release' }>;

const displayDate = new Intl.DateTimeFormat('en-US', { month: 'short', day: 'numeric', year: 'numeric', timeZone: 'UTC' });

/** `v0.0.16` → `v0-0-16`: a release's file name and URL segment. */
export const releaseSlug = (version: string) => version.replaceAll('.', '-');

export const blogPath = (slug: string) => `/blog/${slug}/`;

/** The app's "What's new" feed. Its slug is reserved: no post may be named `releases`. */
export const RELEASE_FEED_SLUG = 'releases';
export const RELEASE_FEED_PATH = `/blog/${RELEASE_FEED_SLUG}.md`;

const SECTIONS: Record<string, ChangeType | 'note'> = {
  New: 'new',
  Improved: 'improved',
  Fixed: 'fixed',
  'Platform notes': 'note',
};

/**
 * Reads a release post's body. Only the four known `##` sections count: list
 * items under New, Improved and Fixed (one line each), and the paragraph under
 * Platform notes. Anything else in the post is the page's business alone.
 */
export function parseReleaseBody(body: string): Pick<ReleaseNotes, 'changes' | 'note'> {
  const changes: ChangeGroup[] = [];
  const note: string[] = [];
  let section: ChangeType | 'note' | undefined;
  for (const raw of body.split('\n')) {
    const line = raw.trim();
    if (line.startsWith('## ')) {
      section = SECTIONS[line.slice(3).trim()];
      continue;
    }
    if (line.startsWith('#')) section = undefined;
    if (!section || line === '') continue;
    if (section === 'note') {
      note.push(line);
    } else if (line.startsWith('- ')) {
      let group = changes.find(candidate => candidate.type === section);
      if (!group) changes.push((group = { type: section, items: [] }));
      group.items.push(line.slice(2).trim());
    }
  }
  return { changes, ...(note.length > 0 ? { note: note.join(' ') } : {}) };
}

const unmarked = (text: string) =>
  text
    .replace(/\[([^\]]+)\]\([^)]*\)/g, '$1')
    // Bold marks go even when unpaired here: the pair may enclose a code span.
    .replace(/(?<!\\)\*\*/g, '')
    .replace(/\\([\\`*_{}<>[\]])/g, '$1');

/**
 * Inline Markdown as plain text: no emphasis marks, no escapes, link text
 * only. A code span keeps its text exactly, whatever it contains.
 */
export function plainText(markdown: string): string {
  let out = '';
  let text = '';
  for (let index = 0; index < markdown.length; ) {
    const fence = /^`+/.exec(markdown.slice(index))?.[0];
    if (!fence || markdown[index - 1] === '\\') {
      text += markdown[index];
      index += 1;
      continue;
    }
    // The span closes at the next run of exactly as many backticks.
    const rest = markdown.slice(index + fence.length);
    const close = new RegExp(`(?<!\`)${fence}(?!\`)`).exec(rest);
    if (!close) {
      text += fence;
      index += fence.length;
      continue;
    }
    const code = rest.slice(0, close.index);
    out += unmarked(text) + (/^ .* $/.test(code) && code.trim() !== '' ? code.slice(1, -1) : code);
    text = '';
    index += fence.length + close.index + fence.length;
  }
  return out + unmarked(text);
}

const versionParts = (version: string) => version.replace(/^v/, '').split('.').map(Number);

/** Newer version first, compared number by number (`v0.0.10` is after `v0.0.9`). */
function byVersionDescending(a: string, b: string): number {
  const [left, right] = [versionParts(a), versionParts(b)];
  for (let index = 0; index < Math.max(left.length, right.length); index += 1) {
    const difference = (right[index] ?? 0) - (left[index] ?? 0);
    if (difference !== 0) return difference;
  }
  return 0;
}

/** Every entry, newest first; on one day, releases lead (newest version first), then posts by name. */
export function blogEntries(posts: BlogPostSource[]): BlogEntry[] {
  const taken = new Set<string>([RELEASE_FEED_SLUG]);
  const entries = posts.map((post): BlogEntry => {
    if (taken.has(post.id)) throw new Error(`blog: "${post.id}" is used by two entries`);
    taken.add(post.id);
    const base = {
      slug: post.id,
      title: post.title,
      description: post.description,
      isoDate: post.date.toISOString().slice(0, 10),
      date: displayDate.format(post.date),
    };
    if (post.version === undefined) return { ...base, kind: 'post', label: post.category };
    if (post.id !== releaseSlug(post.version)) {
      throw new Error(`blog: the release notes for ${post.version} must be named ${releaseSlug(post.version)}.mdx, not ${post.id}.mdx`);
    }
    const release = { version: post.version, tag: post.tag, ...parseReleaseBody(post.body) };
    if (release.changes.length === 0) throw new Error(`blog: ${post.id}.mdx lists no changes under "## New", "## Improved" or "## Fixed"`);
    return { ...base, kind: 'release', label: post.version, release };
  });
  return entries.sort((a, b) => {
    if (a.isoDate !== b.isoDate) return b.isoDate.localeCompare(a.isoDate);
    if (a.kind === 'release' && b.kind === 'release') return byVersionDescending(a.release.version, b.release.version);
    if (a.kind !== b.kind) return a.kind === 'release' ? -1 : 1;
    return a.slug.localeCompare(b.slug);
  });
}

export const releaseEntries = (entries: BlogEntry[]): ReleaseEntry[] =>
  entries.filter((entry): entry is ReleaseEntry => entry.kind === 'release');

const encodeEntities = (text: string) => text.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;');
const feedText = (markdown: string) => encodeEntities(plainText(markdown));

/** One release in the line format `ChangelogRelease.parseMarkdown` reads, without its heading. */
export function releaseFeedLines({ release }: ReleaseEntry): string[] {
  const out: string[] = [];
  if (release.note) out.push(`Notes: ${feedText(release.note)}`, '');
  for (const group of release.changes) {
    for (const item of group.items) out.push(`- [${group.type}] ${feedText(item)}`);
  }
  return out;
}

/**
 * Every release in one document, newest first: the feed the server fetches for
 * the app's "What's new" dialog. Plain text with HTML entities, one release per
 * `## version — date — title` heading.
 */
export function releaseFeedMarkdown(entries: BlogEntry[]): string {
  const out: string[] = ['# Control Center releases', '', '> Every release of Control Center, newest first: what is new, improved and fixed.', ''];
  for (const entry of releaseEntries(entries)) {
    out.push(`## ${entry.release.version} — ${entry.date} — ${encodeEntities(entry.title)}`, '', encodeEntities(entry.description), '', ...releaseFeedLines(entry), '');
  }
  return out.join('\n');
}
