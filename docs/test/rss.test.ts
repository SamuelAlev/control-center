import assert from 'node:assert/strict';
import { existsSync } from 'node:fs';
import { describe, it } from 'node:test';
import { buildBlogFeed, type BlogFeedEntry } from '../src/agentic/blog-feed.ts';
import { cdn } from '../src/data/cdn.ts';

const RELEASES: BlogFeedEntry[] = [
  {
    slug: 'v0-0-1-rc-1',
    version: 'v0.0.1-rc.1',
    isoDate: '2026-09-10',
    title: 'Control Center takes off',
    description: 'The first release candidate.',
  },
  {
    slug: 'v0-0-1',
    version: 'v0.0.1',
    isoDate: '2026-10-01',
    title: 'Control Center 1.0',
    description: 'Generally available.',
  },
  {
    slug: 'why-worktrees',
    isoDate: '2026-10-05',
    title: 'Why worktrees',
    description: 'A post, not a release.',
  },
];

const XML = await buildBlogFeed({ origin: 'https://usectrl.dev', entries: RELEASES }).then((r) => r.text());

describe('blog rss feed', () => {
  it('is RSS 2.0 with one item per entry', () => {
    assert.ok(XML.includes('<rss'), 'missing rss root element');
    assert.ok(XML.includes('<channel>'), 'missing channel');
    assert.equal(XML.match(/<item>/g)?.length, RELEASES.length);
    assert.ok(XML.includes('<pubDate>Thu, 10 Sep 2026'), 'pubDate missing');
  });

  it('links each item to its own blog page', () => {
    assert.ok(XML.includes('<link>https://usectrl.dev/blog/v0-0-1-rc-1/</link>'), 'release link broken');
    assert.ok(XML.includes('<link>https://usectrl.dev/blog/why-worktrees/</link>'), 'post link broken');
  });

  it('prefixes a release title with its version and leaves a post title alone', () => {
    assert.ok(XML.includes('<title>v0.0.1 — Control Center 1.0</title>'));
    assert.ok(XML.includes('<title>Why worktrees</title>'));
  });

  it('advertises a logo as the channel image', () => {
    // RSS 2.0 <channel><image> — readers render it as the feed avatar. The
    // spec requires an absolute url. The mark is the content-hashed file on
    // the files CDN.
    const icon = cdn.feedIcon.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
    assert.match(
      XML,
      new RegExp(`<image>\\s*<url>${icon}</url>\\s*<title>[^<]+</title>\\s*<link>https://usectrl\\.dev</link>\\s*</image>`),
    );
  });

  it('points the logo url at an asset that ships', () => {
    const assetPath = new URL(cdn.feedIcon).pathname;
    assert.ok(existsSync(new URL(`../public${assetPath}`, import.meta.url)), `${assetPath} missing from public/`);
  });
});
