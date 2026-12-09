/**
 * The Control Center blog RSS 2.0 feed, served at /rss.xml: every release and
 * post, each linking to its own page.
 *
 * Pure module — no Astro imports, inputs are passed in — so unit tests
 * assert the emitted XML without booting an Astro build (the same pattern
 * as openapi.ts / negotiation.ts). The page wrapper
 * (src/pages/rss.xml.ts) only wires in the site's origin and the entries.
 */

import rss from "@astrojs/rss";
import { cdn } from "../data/cdn.ts";

/** The subset of a blog entry the feed serializes. */
export interface BlogFeedEntry {
  /** URL segment under `/blog/`. */
  slug: string;
  /** ISO-8601 date, drives <pubDate>. */
  isoDate: string;
  title: string;
  description: string;
  /** A release's version, prefixed to its title; absent for a post. */
  version?: string;
}

export interface BlogFeedInputs {
  /** Absolute site origin, e.g. `https://usectrl.dev` (no trailing slash). */
  origin: string;
  entries: BlogFeedEntry[];
}

const FEED_TITLE = "Control Center — Blog";
const FEED_DESCRIPTION =
  "Release notes for every version of Control Center, and posts on how it is built.";

/**
 * Builds the RSS 2.0 response for the blog. The channel advertises a
 * logo (`<channel><image>`, the brand mark on files.usectrl.dev) because
 * readers render it as the feed avatar. The RSS 2.0 spec requires an
 * absolute url.
 */
export function buildBlogFeed({ origin, entries }: BlogFeedInputs): Response {
  return rss({
    title: FEED_TITLE,
    description: FEED_DESCRIPTION,
    site: origin,
    trailingSlash: true,
    items: entries.map((entry) => ({
      title: entry.version ? `${entry.version} — ${entry.title}` : entry.title,
      description: entry.description,
      pubDate: new Date(entry.isoDate),
      link: `/blog/${entry.slug}/`,
    })),
    customData: `
  <image>
    <url>${cdn.feedIcon}</url>
    <title>${FEED_TITLE}</title>
    <link>${origin}</link>
  </image>`,
  });
}
