// The blog's posts and release notes, from the `blog` content collection
// (src/content/blog/*.mdx). Build-time only: every route that reads this is
// prerendered. A `draft: true` post shows in `astro dev` and is left out of a build.

import { getCollection, type CollectionEntry } from 'astro:content';
import { blogEntries, type BlogEntry, type BlogPostSource } from './blog.ts';

export type BlogPost = CollectionEntry<'blog'>;

export async function getBlogPosts(): Promise<BlogPost[]> {
  return getCollection('blog', ({ data }) => import.meta.env.DEV || !data.draft);
}

export const postSource = (post: BlogPost): BlogPostSource => ({
  id: post.id,
  title: post.data.title,
  description: post.data.description,
  date: post.data.date,
  category: post.data.category,
  version: post.data.version,
  tag: post.data.tag,
  body: post.body ?? '',
});

export async function getBlogEntries(): Promise<BlogEntry[]> {
  return blogEntries((await getBlogPosts()).map(postSource));
}
