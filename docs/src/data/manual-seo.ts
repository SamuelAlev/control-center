// Search titles for English manual pages.
//
// A guide's heading is written for someone already in the manual ("Run a
// headless server"). Someone searching does not know the product's vocabulary,
// so the page's `<title>` and social title can say the same thing in the words
// they would type ("Run AI coding agents on a self-hosted headless server").
// The heading, sidebar label and body stay as authored.
//
// Kept here, not in frontmatter, on purpose: a frontmatter edit changes the
// page's source hash and marks its 33 translations stale, and translations are
// not indexed (see `indexedSiteLocales`), so they have no use for a search title.
//
// Rules: a title names only what the page covers; it is a hypothesis about
// what people search, so change it when Search Console says otherwise; keep it
// under about 60 characters so it is not cut off in results.

/** English manual id (`manual/guides/run-headless-server`) → the title search engines see. */
export const manualSearchTitles: Readonly<Record<string, string>> = {
  'manual/quick-start': 'Quick start: run your first AI coding agent on your repo',
  'manual/install': 'Install Control Center on macOS, Windows or Linux',

  'manual/guides/run-headless-server': 'Run AI coding agents on a self-hosted headless server',
  'manual/guides/parallel-agents': 'Run AI coding agents in parallel without collisions',
  'manual/guides/create-agent': 'Create and configure an AI coding agent',
  'manual/guides/delegate-tickets': 'Delegate tickets to AI coding agents',
  'manual/guides/pursue-a-goal': 'Give an AI agent a long-running goal',
  'manual/guides/schedules-and-wakes': 'Schedule AI agents and wake them on events',
  'manual/guides/debug-a-failing-test': 'Debug a failing test with an AI agent and a real debugger',
  'manual/guides/use-rigs': 'Give an AI agent a browser, desktop or phone to test on',
  'manual/guides/manage-costs': 'Track and cap what AI coding agents spend',

  'manual/guides/github-integration': 'Connect GitHub for PR review and AI coding agents',
  'manual/guides/connect-forges': 'Connect GitHub, GitLab or Bitbucket',
  'manual/guides/slack-integration': 'Run AI coding agents from Slack',
  'manual/guides/linear-integration': 'Connect Linear tickets to AI coding agents',
  'manual/guides/mcp-server': "Connect an MCP client to Control Center's MCP server",

  'manual/guides/ai-review': 'AI code review for GitHub pull requests',
  'manual/guides/review-merge-pr': 'Review and merge pull requests in one workbench',
  'manual/guides/dispatch-reviewers': 'Send AI reviewer agents at a pull request',

  'manual/guides/create-pipeline': 'Build a DAG pipeline for AI coding agents',
  'manual/guides/pipeline-triggers': 'Trigger a pipeline on a schedule, webhook or event',

  'manual/guides/configure-guardrails': 'Guardrails for AI coding agents: allow, ask or deny',
  'manual/guides/sandbox-policies': 'Sandbox AI coding agents and control what they reach',
  'manual/guides/sso-oidc': 'Single sign-on with OIDC: Keycloak, Auth0, Zitadel, Pocket ID',

  'manual/guides/record-meeting': 'Record and transcribe a meeting, with notes and action items',
  'manual/guides/code-search': 'Search a codebase with a code graph',

  'manual/tutorials/first-agent': 'Tutorial: dispatch your first AI coding agent',
  'manual/tutorials/first-chat-bridge': 'Tutorial: get an AI agent answering in a Slack thread',
  'manual/tutorials/first-pr': 'Tutorial: review and merge your first pull request',
};
