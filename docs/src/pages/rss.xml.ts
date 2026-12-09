import type { APIContext } from "astro";
import { buildBlogFeed } from "../agentic/blog-feed";
import { getBlogEntries } from "../data/blog-posts";

export const prerender = true;

export async function GET(context: APIContext) {
  // Falls back to the configured `site` (astro.config.mjs).
  const origin = (context.site ?? new URL("https://usectrl.dev")).origin;
  const entries = (await getBlogEntries()).map((entry) => ({
    slug: entry.slug,
    isoDate: entry.isoDate,
    title: entry.title,
    description: entry.description,
    version: entry.kind === "release" ? entry.release.version : undefined,
  }));
  return buildBlogFeed({ origin, entries });
}
