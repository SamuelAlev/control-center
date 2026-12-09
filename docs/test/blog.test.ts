import assert from 'node:assert/strict';
import { existsSync, readdirSync, readFileSync } from 'node:fs';
import { describe, it } from 'node:test';
import {
  blogEntries,
  blogPath,
  parseReleaseBody,
  plainText,
  RELEASE_FEED_PATH,
  releaseEntries,
  releaseFeedMarkdown,
  releaseSlug,
  type BlogPostSource,
} from '../src/data/blog.ts';
import { manualSearchTitles } from '../src/data/manual-seo.ts';

const post = (id: string, date: string, extra: Partial<BlogPostSource> = {}): BlogPostSource => ({
  id,
  title: id,
  description: `About ${id}.`,
  date: new Date(date),
  category: 'Idea',
  body: '',
  ...extra,
});
const release = (version: string, date: string, body = '## New\n\n- **One.** A change.\n') =>
  post(releaseSlug(version), date, { version, tag: 'Patch release', body });

/** The published posts, read the way the content collection does: frontmatter, then body. */
function publishedPosts(): BlogPostSource[] {
  const dir = new URL('../src/content/blog/', import.meta.url);
  return readdirSync(dir).filter(name => name.endsWith('.mdx')).map((name) => {
    const [, frontmatter, body] = /^---\n([\s\S]*?)\n---\n([\s\S]*)$/.exec(readFileSync(new URL(name, dir), 'utf8'))!;
    const field = (key: string) => {
      const value = new RegExp(`^${key}: (.*)$`, 'm').exec(frontmatter)?.[1];
      return value === undefined ? undefined : value.startsWith('"') ? (JSON.parse(value) as string) : value;
    };
    return {
      id: name.replace(/\.mdx$/, ''),
      title: field('title')!,
      description: field('description')!,
      date: new Date(field('date')!),
      category: field('category') ?? 'Post',
      version: field('version'),
      tag: field('tag'),
      body,
    };
  });
}

describe('blog entries', () => {
  it('lists posts and releases together, newest first', () => {
    const entries = blogEntries([post('from-the-past', '1999-01-01'), release('v1.2.3', '2026-01-01'), post('from-the-future', '2999-01-01')]);
    assert.deepEqual(entries.map(entry => entry.slug), ['from-the-future', 'v1-2-3', 'from-the-past']);
    assert.equal(entries[0].label, 'Idea');
    assert.equal(entries[0].date, 'Jan 1, 2999');
    assert.equal(entries[1].label, 'v1.2.3');
    assert.equal(blogPath(entries[1].slug), '/blog/v1-2-3/');
  });

  it('orders same-day entries: releases by version number, then posts', () => {
    const entries = blogEntries([post('a-post', '2026-10-16'), release('v0.0.9', '2026-10-16'), release('v0.0.10', '2026-10-16'), release('v0.0.100', '2026-10-16')]);
    assert.deepEqual(entries.map(entry => entry.slug), ['v0-0-100', 'v0-0-10', 'v0-0-9', 'a-post']);
  });

  it('refuses two entries on one URL, and the feed\'s own', () => {
    assert.throws(() => blogEntries([post('twice', '2026-01-01'), post('twice', '2026-01-02')]), /used by two entries/);
    assert.throws(() => blogEntries([post('releases', '2026-01-01')]), /used by two entries/);
    assert.equal(RELEASE_FEED_PATH, '/blog/releases.md');
  });

  it('refuses release notes that the update feed could not link to or show', () => {
    assert.throws(() => blogEntries([post('our-big-release', '2026-01-01', { version: 'v1.2.3' })]), /must be named v1-2-3\.mdx/);
    assert.throws(() => blogEntries([release('v1.2.3', '2026-01-01', 'Just prose.')]), /lists no changes/);
  });
});

describe('release notes', () => {
  it('reads the change sections and the platform note, and nothing else', () => {
    const body = [
      '<PipelineViz branch="x" />',
      '',
      'An opening paragraph.',
      '',
      '## New',
      '',
      '- **Documents.** A new `/` menu.',
      '- Second.',
      '',
      '## Why we did it',
      '',
      '- Not a change.',
      '',
      '## Fixed',
      '',
      '- A crash.',
      '',
      '## Platform notes',
      '',
      'macOS only.',
      'Second line.',
    ].join('\n');
    assert.deepEqual(parseReleaseBody(body), {
      changes: [
        { type: 'new', items: ['**Documents.** A new `/` menu.', 'Second.'] },
        { type: 'fixed', items: ['A crash.'] },
      ],
      note: 'macOS only. Second line.',
    });
  });

  it('turns inline Markdown into the plain text the app shows', () => {
    assert.equal(plainText('**Documents.** A `/` menu, `` a`b ``, a [link](https://example.com) and 2 \\* 3 \\< 7'), 'Documents. A / menu, a`b, a link and 2 * 3 < 7');
    assert.equal(plainText('Escapes: `\\*` stays, as does ```` ```tsx ```` in **`code`**.'), 'Escapes: \\* stays, as does ```tsx in code.');
  });

  it('writes the feed in the line format the app parses', () => {
    const feed = releaseFeedMarkdown(blogEntries([
      post('an-idea', '2026-03-01'),
      release('v1.2.3', '2026-02-01', '## New\n\n- **Rules.** `remember <rule>` & more.\n\n## Fixed\n\n- A crash.\n\n## Platform notes\n\n**macOS** only.\n'),
    ]));
    assert.ok(feed.includes('## v1.2.3 — Feb 1, 2026 — v1-2-3\n\nAbout v1-2-3.\n\nNotes: macOS only.\n\n- [new] Rules. remember &lt;rule&gt; &amp; more.\n- [fixed] A crash.\n'), feed);
    assert.ok(!feed.includes('an-idea'));
  });
});

describe('the published blog', () => {
  const entries = blogEntries(publishedPosts());

  it('names every release post after its version, and gives each one changes', () => {
    const releases = releaseEntries(entries);
    assert.ok(releases.length >= 9);
    for (const entry of releases) {
      assert.equal(entry.slug, releaseSlug(entry.release.version));
      assert.match(entry.date, /^[A-Z][a-z]{2} \d{1,2}, \d{4}$/, 'the app parses this date format');
      for (const group of entry.release.changes) assert.ok(group.items.length > 0);
    }
    const versions = releases.map(entry => entry.release.version);
    assert.equal(versions.indexOf('v0.0.10') + 1, versions.indexOf('v0.0.9'), 'v0.0.10 and v0.0.9 share a day');
  });

  it('keeps release items on one line each, so the feed carries all of them', () => {
    for (const source of publishedPosts().filter(candidate => candidate.version)) {
      const listed = source.body.split('\n').filter(line => /^- /.test(line)).length;
      const parsed = parseReleaseBody(source.body).changes.reduce((sum, group) => sum + group.items.length, 0);
      assert.equal(parsed, listed, `${source.id}: every "- " line must sit under New, Improved or Fixed`);
      assert.ok(!/^[ \t]+\S/m.test(source.body.replace(/^<[A-Z].*$/gm, '')), `${source.id}: no wrapped or nested lines`);
    }
  });
});

describe('manual search titles', () => {
  it('names real English manual pages and fits a result line', () => {
    for (const [id, title] of Object.entries(manualSearchTitles)) {
      const base = new URL(`../src/content/docs/${id}`, import.meta.url).pathname;
      assert.ok(existsSync(`${base}.mdx`) || existsSync(`${base}/index.mdx`), `${id} is not a manual page`);
      assert.ok(title.length <= 62, `${id}: "${title}" is ${title.length} characters`);
    }
  });
});
