// /<page>.md — markdown twins of every content page (docs, compare, blog,
// about, contact, developers), prerendered as static assets, and
// /blog/releases.md: every release in one document, the feed the app's
// "What's new" dialog reads (src/data/blog.ts). The
// worker (src/worker.ts) serves the same asset when a client sends
// `Accept: text/markdown` on the page's own URL.
import type { APIRoute, GetStaticPaths } from 'astro';
import { getMarkdownPages } from '../agentic/markdown-pages';
import { RELEASE_FEED_PATH, releaseFeedMarkdown } from '../data/blog';
import { getBlogEntries } from '../data/blog-posts';

export const prerender = true;

export const getStaticPaths: GetStaticPaths = async () => {
  const origin = 'https://usectrl.dev';
  const pages = await getMarkdownPages(origin);
  return [
    ...pages
      .filter((p) => p.path !== '/')
      .map((p) => ({
        params: { slug: p.path.replace(/^\//, '').replace(/\/$/, '') },
        props: { markdown: p.markdown },
      })),
    { params: { slug: RELEASE_FEED_PATH.replace(/^\//, '').replace(/\.md$/, '') }, props: { markdown: releaseFeedMarkdown(await getBlogEntries()) } },
  ];
};

export const GET: APIRoute<{ markdown: string }> = ({ props }) =>
  new Response(props.markdown, {
    headers: { 'Content-Type': 'text/markdown; charset=utf-8' },
  });
