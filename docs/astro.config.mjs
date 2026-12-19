// @ts-check
import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";

import tailwindcss from "@tailwindcss/vite";

import mdx from "@astrojs/mdx";

import cloudflare from "@astrojs/cloudflare";

import sitemap from "@astrojs/sitemap";

import {
  bundledComponents,
  dartDependencies,
} from "./src/data/third-party.build.mjs";
import { readFileSync, readdirSync } from "node:fs";
import { fileURLToPath } from "node:url";

import { cdn } from "./src/data/cdn.ts";
import { APPLE_TOUCH_ICON_PATH, FAVICON_ICO_PATH, FAVICON_PATH } from "./src/data/site.ts";
import { siteLocales, siteRtl } from "./src/data/locales.ts";
import { inSitemap, manualRedirect, sitemapAlternates } from "./src/data/manual-paths.ts";
import { manualTranslations, readManualRoutes } from "./scripts/manual-i18n.ts";
import { tableScroll } from "./src/table-scroll.ts";

function thirdPartyManifest() {
  const id = "virtual:third-party";
  const resolved = "\0" + id;
  return {
    name: "cc-third-party-manifest",
    resolveId: (source) => (source === id ? resolved : null),
    load(source) {
      if (source !== resolved) return null;
      return [
        `export const components = ${JSON.stringify(bundledComponents())};`,
        `export const dartDeps = ${JSON.stringify(dartDependencies())};`,
      ].join("\n");
    },
  };
}


const site = "https://usectrl.dev";
const socialImage = cdn.ogImage;

const localeDirectory = new URL("./src/content/i18n/", import.meta.url);
const uiLocales = Object.fromEntries(
  readdirSync(localeDirectory).filter((file) => file.endsWith(".json")).map((file) => [
    file.slice(0, -5),
    JSON.parse(readFileSync(new URL(file, localeDirectory), "utf8")),
  ]),
);
const ui = uiLocales.en;

/**
 * Keeps the docs out of the Worker. Pages are prerendered and the MCP server
 * reads the build's page index (src/agentic/mcp-http.ts), yet the Worker build
 * would carry every docs page: Astro emits the content data store and one
 * chunk per MDX page as server entries, and Starlight's middleware imports
 * `astro:content` for its UI strings (30 MB gzip with the translated manual,
 * over Cloudflare's limit). In the build's `ssr` environment only, those
 * entries are empty and `astro:content` is this stand-in: the i18n collection
 * Starlight reads, and a loud error for anything else.
 */
function serverContentStandIn() {
  const id = "\0cc:server-content";
  return {
    name: "cc-server-content-stand-in",
    enforce: "pre",
    apply: "build",
    applyToEnvironment: (environment) => environment.name === "ssr",
    resolveId: (source) => (source === "astro:content" ? id : null),
    transform(code, source) {
      // After every loader: the data store (a devalue-flattened Map) and the
      // MDX module map, emptied.
      if (source === "\0astro:data-layer-content") return 'export default JSON.parse(\'[["Map"]]\');';
      if (source.endsWith("/.astro/content-modules.mjs")) return "export default new Map();";
      return null;
    },
    load(source) {
      if (source !== id) return null;
      const i18n = Object.entries(uiLocales).map(([lang, data]) => ({ id: lang, collection: "i18n", data }));
      return [
        `const i18n = ${JSON.stringify(i18n)};`,
        "export async function getCollection(collection) {",
        "  if (collection === 'i18n') return i18n;",
        "  throw new Error(`astro:content \"${collection}\" is build-time only on this site: prerender the route that reads it.`);",
        "}",
      ].join("\n");
    },
  };
}
const socialImageAlt = ui["docs.socialImageAlt"];

// Each locale's translated manual slugs, from the locale pages' `slug` frontmatter.
const manualRoutes = readManualRoutes(fileURLToPath(new URL(".", import.meta.url)));

/** @typedef {{label: string, slug?: string, collapsed?: boolean, items?: SidebarItem[]}} SidebarItem */
/** Resolve locale keys into Starlight's native label/translations fields.
 * @param {SidebarItem} item
 */
function localizeSidebar(item) {
  const key = item.label;
  return {
    ...item,
    label: ui[key],
    translations: Object.fromEntries(
      Object.entries(uiLocales).flatMap(([language, messages]) =>
        typeof messages[key] === "string" && messages[key] !== "" ? [[language, messages[key]]] : [],
      ),
    ),
    ...(item.items ? { items: item.items.map(localizeSidebar) } : {}),
  };
}

// https://astro.build/config
export default defineConfig({
  base: "/",
  site,


  integrations: [
    // Fails the build while any part of the manual is untranslated or stale.
    manualTranslations(),
    // Frames each Markdown and MDX table in a scroll wrapper (a Sätteri plugin).
    tableScroll(),
    starlight({
      title: Object.fromEntries([
        ["en", ui["docs.siteTitle"]],
        ...siteLocales.map(({ id }) => [id, uiLocales[id]?.["docs.siteTitle"] || ui["docs.siteTitle"]]),
      ]),
      defaultLocale: "root",
      // Translated manual slugs: sidebar, prev/next, hreflang (src/data/manual-paths.ts).
      routeMiddleware: "./src/starlight-route-data.ts",
      locales: Object.fromEntries(
        siteLocales.map(({ id, name }) => [
          id === "en-US" ? "root" : id,
          { label: name, lang: id === "en-US" ? "en" : id, dir: siteRtl.has(id) ? "rtl" : "ltr" },
        ]),
      ),
      favicon: FAVICON_PATH,
      customCss: ["./src/styles/starlight.css"],
      components: {
        Header: "./src/components/starlight/Header.astro",
        Footer: "./src/components/starlight/Footer.astro",
        LanguageSelect: "./src/components/starlight/LanguageSelect.astro",
        Sidebar: "./src/components/starlight/Sidebar.astro",
        ThemeSelect: "./src/components/starlight/ThemeSelect.astro",
        Head: "./src/components/starlight/Head.astro",
      },
      titleDelimiter: " \\\\ ",
      head: [
        { tag: "meta", attrs: { property: "og:image", content: socialImage } },
        { tag: "meta", attrs: { property: "og:image:width", content: "1200" } },
        { tag: "meta", attrs: { property: "og:image:height", content: "630" } },
        { tag: "meta", attrs: { property: "og:image:alt", content: socialImageAlt } },
        { tag: "meta", attrs: { name: "twitter:image", content: socialImage } },
        { tag: "meta", attrs: { name: "twitter:image:alt", content: socialImageAlt } },
        // Bitmap icons beside the SVG `favicon` above, as on the marketing pages.
        { tag: "link", attrs: { rel: "icon", href: FAVICON_ICO_PATH, sizes: "48x48" } },
        { tag: "link", attrs: { rel: "apple-touch-icon", href: APPLE_TOUCH_ICON_PATH } },
        {
          tag: "link",
          attrs: {
            rel: "preload",
            href: cdn.fonts.manrope,
            as: "font",
            type: "font/woff2",
            crossorigin: true,
          },
        },
        {
          tag: "link",
          attrs: {
            rel: "preload",
            href: cdn.fonts.firaCode,
            as: "font",
            type: "font/woff2",
            crossorigin: true,
          },
        },
      ],
      expressiveCode: {
        themes: ["github-light", "github-dark"],
        styleOverrides: {
          borderRadius: "0",
          borderColor: "var(--cc-border)",
          codeBackground: "var(--cc-rail)",
          codeFontFamily: "var(--cc-font-mono)",
          codeFontSize: "0.8125rem",
          frames: {
            editorTabBarBackground: "var(--cc-surface)",
            editorActiveTabBackground: "var(--cc-panel)",
            editorActiveTabIndicatorBottomColor: "var(--cc-accent)",
            terminalBackground: "var(--cc-rail)",
            terminalTitlebarBackground: "var(--cc-surface)",
            frameBoxShadowCssValue: "none",
          },
        },
      },
      social: [
        {
          icon: "github",
          label: ui["docs.socialGitHub"],
          href: "https://github.com/SamuelAlev/control-center",
        },
      ],
      sidebar: [
        {
          label: "docs.sidebar.gettingStarted",
          items: [
            { label: "docs.sidebar.gettingStartedIntroduction", slug: "manual" },
            { label: "docs.sidebar.quickStart", slug: "manual/quick-start" },
            { label: "docs.sidebar.install", slug: "manual/install" },
          ],
        },
        {
          label: "docs.sidebar.tutorials",
          items: [
            { label: "docs.sidebar.tutorialsOverview", slug: "manual/tutorials" },
            {
              label: "docs.sidebar.tutorialsFirstWorkspace",
              slug: "manual/tutorials/first-workspace",
            },
            {
              label: "docs.sidebar.tutorialsFirstAgent",
              slug: "manual/tutorials/first-agent",
            },
            {
              label: "docs.sidebar.tutorialsFirstPr",
              slug: "manual/tutorials/first-pr",
            },
            {
              label: "docs.sidebar.tutorialsFirstPipeline",
              slug: "manual/tutorials/first-pipeline",
            },
          ],
        },
        {
          label: "docs.sidebar.guides",
          items: [
            { label: "docs.sidebar.guidesOverview", slug: "manual/guides" },
            {
              label: "docs.sidebar.guidesCollaboration",
              items: [
                { label: "docs.sidebar.guidesSpaces", slug: "manual/guides/spaces" },
                { label: "docs.sidebar.guidesDocuments", slug: "manual/guides/documents" },
                { label: "docs.sidebar.guidesManageTickets", slug: "manual/guides/manage-tickets" },
                { label: "docs.sidebar.guidesRecordMeeting", slug: "manual/guides/record-meeting" },
                { label: "docs.sidebar.guidesTriageInbox", slug: "manual/guides/triage-inbox" },
                { label: "docs.sidebar.guidesFocusMode", slug: "manual/guides/focus-mode" },
              ],
            },
            {
              label: "docs.sidebar.guidesAgentsAndCode",
              items: [
                { label: "docs.sidebar.guidesCreateAgent", slug: "manual/guides/create-agent" },
                { label: "docs.sidebar.guidesParallelAgents", slug: "manual/guides/parallel-agents" },
                { label: "docs.sidebar.guidesReviewMergePr", slug: "manual/guides/review-merge-pr" },
                { label: "docs.sidebar.guidesAddRepos", slug: "manual/guides/add-repos" },
                { label: "docs.sidebar.guidesEnvironments", slug: "manual/guides/environments" },
                { label: "docs.sidebar.guidesUseRigs", slug: "manual/guides/use-rigs" },
                { label: "docs.sidebar.guidesDebugAFailingTest", slug: "manual/guides/debug-a-failing-test" },
                { label: "docs.sidebar.guidesManageSkills", slug: "manual/guides/manage-skills" },
                { label: "docs.sidebar.guidesAdapters", slug: "manual/guides/adapters" },
                { label: "docs.sidebar.guidesManageCosts", slug: "manual/guides/manage-costs" },
              ],
            },
            {
              label: "docs.sidebar.guidesAutomation",
              items: [
                { label: "docs.sidebar.guidesPlanStudio", slug: "manual/guides/plan-studio" },
                { label: "docs.sidebar.guidesPursueGoal", slug: "manual/guides/pursue-a-goal" },
                { label: "docs.sidebar.guidesSchedulesWakes", slug: "manual/guides/schedules-and-wakes" },
                { label: "docs.sidebar.guidesCreatePipeline", slug: "manual/guides/create-pipeline" },
              ],
            },
            {
              label: "docs.sidebar.guidesIntegrations",
              items: [
                { label: "docs.sidebar.guidesConnectForges", slug: "manual/guides/connect-forges" },
                { label: "docs.sidebar.guidesLinearIntegration", slug: "manual/guides/linear-integration" },
                { label: "docs.sidebar.guidesSlackIntegration", slug: "manual/guides/slack-integration" },
                { label: "docs.sidebar.guidesMcpServer", slug: "manual/guides/mcp-server" },
              ],
            },
            {
              label: "docs.sidebar.guidesAdminAndHosting",
              items: [
                { label: "docs.sidebar.guidesManageMembers", slug: "manual/guides/manage-members" },
                { label: "docs.sidebar.guidesConfigureGuardrails", slug: "manual/guides/configure-guardrails" },
                { label: "docs.sidebar.guidesRunHeadlessServer", slug: "manual/guides/run-headless-server" },
                { label: "docs.sidebar.guidesPairADevice", slug: "manual/guides/pair-a-device" },
                { label: "docs.sidebar.guidesRunConnect", slug: "manual/guides/run-connect" },
                { label: "docs.sidebar.guidesBackUpAndRestore", slug: "manual/guides/back-up-and-restore" },
                { label: "docs.sidebar.guidesSsoOidc", slug: "manual/guides/sso-oidc" },
              ],
            },
          ],
        },
        {
          label: "docs.sidebar.concepts",
          items: [
            { label: "docs.sidebar.conceptsOverview", slug: "manual/concepts" },
            {
              label: "docs.sidebar.conceptsCore",
              items: [
                { label: "docs.sidebar.conceptsWorkspaces", slug: "manual/concepts/workspaces" },
                { label: "docs.sidebar.conceptsAgentModel", slug: "manual/concepts/agent-model" },
                { label: "docs.sidebar.conceptsMemoryKnowledge", slug: "manual/concepts/memory-knowledge" },
                { label: "docs.sidebar.conceptsMeetings", slug: "manual/concepts/meetings" },
              ],
            },
            {
              label: "docs.sidebar.conceptsDirectingTheWork",
              items: [
                { label: "docs.sidebar.conceptsTickets", slug: "manual/concepts/tickets" },
                { label: "docs.sidebar.conceptsAiReview", slug: "manual/concepts/ai-review" },
                { label: "docs.sidebar.conceptsEvalsAndQuality", slug: "manual/concepts/evals-and-quality" },
                { label: "docs.sidebar.conceptsCodeMode", slug: "manual/concepts/code-mode" },
              ],
            },
            {
              label: "docs.sidebar.conceptsSecurityAndArchitecture",
              items: [
                { label: "docs.sidebar.conceptsSandboxSecurity", slug: "manual/concepts/sandbox-security" },
                { label: "docs.sidebar.conceptsAuthorization", slug: "manual/concepts/authorization" },
                { label: "docs.sidebar.conceptsRigs", slug: "manual/concepts/rigs" },
                { label: "docs.sidebar.conceptsRemoteControl", slug: "manual/concepts/remote-control" },
                { label: "docs.sidebar.conceptsArchitecture", slug: "manual/concepts/architecture" },
              ],
            },
          ],
        },
        {
          label: "docs.sidebar.reference",
          items: [
            { label: "docs.sidebar.referenceOverview", slug: "manual/reference" },
            { label: "docs.sidebar.referenceSlashCommands", slug: "manual/reference/slash-commands" },
            { label: "docs.sidebar.referenceGlossary", slug: "manual/reference/glossary" },
            { label: "docs.sidebar.referenceMcpTools", slug: "manual/reference/mcp-tools" },
            { label: "docs.sidebar.referenceAgentConfiguration", slug: "manual/reference/agent-configuration" },
            { label: "docs.sidebar.referencePipelineSteps", slug: "manual/reference/pipeline-steps" },
            { label: "docs.sidebar.referenceEnvironments", slug: "manual/reference/environments" },
            { label: "docs.sidebar.referenceCcServerCli", slug: "manual/reference/cc-server-cli" },
            { label: "docs.sidebar.referenceSandboxBackends", slug: "manual/reference/sandbox-backends" },
            { label: "docs.sidebar.referenceConnect", slug: "manual/reference/connect" },
            { label: "docs.sidebar.referenceTelemetry", slug: "manual/reference/telemetry" },
          ],
        },
      ].map(localizeSidebar),
    }),
    // Replaces Starlight's sitemap, which pairs locales by URL prefix: manual
    // pages pair by translated slug, and Starlight's prefixed English fallback
    // of a translated page (a Worker redirect) is left out, as is every page of
    // a locale search engines may not index (indexedSiteLocales).
    sitemap({
      filter: (page) => inSitemap(page) && manualRedirect(new URL(page).pathname, manualRoutes) === null,
      serialize: (item) => ({ ...item, links: sitemapAlternates(item.url, manualRoutes) }),
    }),
    mdx(),
  ],

  vite: {
    plugins: [tailwindcss(), thirdPartyManifest(), serverContentStandIn()],
  },

  adapter: cloudflare(),
});
