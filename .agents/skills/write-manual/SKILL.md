---
name: write-manual
description: Create, edit, consolidate, or audit English Control Center manual pages (docs/src/content/docs/manual/) using a clean Diátaxis layout and plain-English readability for developers, PMs, and designers. Use when adding docs for a new feature, rewriting verbose or outdated pages, merging overlapping guides, or checking docs structure before translation.
user-invocable: true
---

# Write the Control Center manual

Write the English manual (`docs/src/content/docs/manual/**`) for **developers first, plus non-coding teammates** (PMs, designers, admins) reading alongside them. Follow Diátaxis strictly: every page answers one reader question and stays in one quadrant.

For copy-ready page skeletons, see [Page templates](./references/templates.md). For translating pages after editing English, use `.agents/skills/translate-manual/SKILL.md`.

## 1. Pick the right Diátaxis quadrant

| Quadrant | Folder | Reader goal | Target length | Include | Leave out | Closing section |
| --- | --- | --- | --- | --- | --- | --- |
| **Tutorial** | `manual/tutorials/` | Learn by completing one safe, end-to-end walkthrough | ~250–450 words | Prerequisites, exact numbered `<Steps>`, one reproducible outcome | Option catalogs, deep architecture, edge cases | `## Recap` + `**Next:**` link |
| **How-to guide** | `manual/guides/` | Solve a concrete task or workflow | ~400–900 words | Goal first, `<Steps>`/`<Tabs>`, exact UI paths, short troubleshooting | Long theory, exhaustive flag tables, full beginner onboarding | `## Related guides` and/or `## Related concepts` |
| **Concept** | `manual/concepts/` | Understand how a system works and why | ~350–700 words | Mental model, lifecycle, boundaries, concrete tradeoffs | Step-by-step UI clicks, CLI flag dumps | `## Related guides` and/or `## Related concepts` |
| **Reference** | `manual/reference/` | Look up exact facts accurately | As complete as needed (scannable tables) | Flags, env vars, defaults, enums, shortcuts, tool names, routes | Tutorials, marketing copy, speculative advice | `## See also` |

Top-level getting-started pages (`manual/index.mdx`, `manual/install.mdx`, `manual/quick-start.mdx`) orient new readers and link straight into the four quadrants.

**Never mix quadrants on one page.** When a guide needs background theory, give a one-sentence summary and link to the Concept page. When a guide accumulates a wall of flags or env vars, put the table in Reference and link to it.

## 2. Consolidate before adding a page

Prefer extending an existing workflow page over adding a small standalone page. One complete guide beats three thin pages that split the same task.

Match the sidebar grouping in `docs/astro.config.mjs`:

- **Getting started:** Introduction, Quick start, Install
- **Tutorials:** ordered short lessons
- **How-to guides:**
  - *Everyday collaboration* (`docs.sidebar.guidesCollaboration`)
  - *Agents and code* (`docs.sidebar.guidesAgentsAndCode`)
  - *Plans, goals and automation* (`docs.sidebar.guidesAutomation`)
  - *Integrations* (`docs.sidebar.guidesIntegrations`)
  - *Team, security and self-hosting* (`docs.sidebar.guidesAdminAndHosting`)
- **Concepts:**
  - *Core ideas* (`docs.sidebar.conceptsCore`)
  - *Security, architecture and reach* (`docs.sidebar.conceptsSecurityAndArchitecture`)
- **Reference:** one authoritative page per lookup domain

## 3. Write for humans first

- **Lead with plain English.** Explain what a feature does for the user in sentence one, before naming internal classes, flags, or RPC ops.
- **Short paragraphs, active voice.** Aim for 2–4 sentences per paragraph. Use bullets or tables for three or more items.
- **Use exact UI labels.** Quote buttons and settings paths in bold with `→`, e.g., **Settings → Workspace → Agents**.
- **Hide rare details in `<details>`.** Keep the main path clean for 90% of readers; put edge cases and advanced overrides inside collapsible `<details><summary>…</summary>…</details>` blocks.
- **Skip filler and AI tells.** Avoid corporate fluff, meta-commentary, excessive em dashes, and repetitive "It's not just X, it's Y" framing. Follow `.agents/skills/unslop-text/SKILL.md` when drafting or polishing prose.
- **Verify against code, not old docs.** Check Control Center behavior against wired call sites in `lib/` and `packages/`. Match terminology in `GLOSSARY.md`.

## 4. Starlight and MDX rules

- **Frontmatter:** include `title` and `description` (one crisp sentence). Do **not** add SEO-only overrides to frontmatter; put search titles (~60 chars or fewer) in `docs/src/data/manual-seo.ts` so SEO edits do not change `sourceHash` or stale 33 translations.
- **Components:** import from `@astrojs/starlight/components` where structure helps: `<Steps>`, `<Tabs>`/`<TabItem>`, `<CardGrid>`, `<LinkCard>`, `<LinkButton>`. Use Starlight admonitions (`:::note`, `:::tip`, `:::caution`, `:::danger`) sparingly for real callouts.
- **MDX syntax traps:** never write a bare `<` before a digit or placeholder in prose (MDX parses `<80%` or `<id>` as JSX). Write `under 80%` or wrap placeholders in backticks (`` `<id>` ``).
- **Links and anchors:** always use root-relative, trailing-slash Starlight paths like `/manual/concepts/agent-model/`. Verify `#anchor` fragments match the target page's slugified heading text.
- **Special page invariants:**
  - `manual/guides/sso-oidc.mdx`: keep `SsoCheck` imported and rendered for both `kind="oidc"` and `kind="saml"`.
  - `manual/reference/glossary.mdx`: keep `StructuredData` and `glossaryTerms` JSON-LD synced 1:1 with the prose definitions.

## 5. Wire additions, renames, and deletions

1. **Sidebar & section index:** register new/renamed/removed pages in `docs/astro.config.mjs` and the owning section's `index.mdx`.
2. **Sidebar labels (i18n):** add every new `docs.sidebar.*` key to `docs/src/content/i18n/en.json` with English text, and add the same key with `""` to every sibling `docs/src/content/i18n/<locale>.json` file.
3. **SEO titles:** remove deleted slugs and update renamed slugs in `docs/src/data/manual-seo.ts`.
4. **External references:** before renaming or deleting a page, search `docs/src/`, `lib/`, and `packages/` (excluding `docs/src/content/docs/`) for `/manual/<old-slug>` and update callers or stop and confirm before breaking an app link.
5. **Do not edit translated manuals unless asked.** Leave `docs/src/content/docs/<locale>/manual/` untouched when updating English only, and report that `pnpm -C docs build` will fail in `manualTranslations()` until translations are updated or pruned via `.agents/skills/translate-manual/SKILL.md` (`pnpm -C docs i18n`).

## 6. Verify before finishing

Run from the repository root (or omit `-C docs` inside `docs/`):

1. `pnpm -C docs astro sync` — validates content schemas, config, and generated types (`astro sync` warns, not fails, on stale locales).
2. `pnpm -C docs test` — verifies docs unit tests, including `manualSearchTitles` pointing to real English pages.
3. **MDX & link audit:** compile-check edited `.mdx` files with `@mdx-js/mdx` (stripping frontmatter and `:::` admonition fences) to catch JSX parse errors, and confirm:
   - zero frontmatter errors (`title` and `description` present)
   - 1:1 sidebar coverage in `docs/astro.config.mjs` (no missing, extra, or duplicate slugs, no missing `docs.sidebar.*` keys)
   - every internal `/manual/.../` link has a trailing slash, resolves to an existing page, and any `#anchor` matches a real heading
   - zero broken `/manual/...` links outside `docs/src/content/docs/`
4. When locale translations are synced, finish with `pnpm -C docs i18n check && pnpm -C docs build`.
