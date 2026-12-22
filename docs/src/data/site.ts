// Site-wide constants and the canonical product overview. Single source for
// the landing markdown twin, llms.txt, llms-full.txt and the MCP page index,
// so every agent-facing surface describes the product identically.

export const SITE_NAME = 'Control Center';
export const REPO_URL = 'https://github.com/SamuelAlev/control-center';
export const ISSUES_URL = `${REPO_URL}/issues`;
export const WEB_APP_URL = 'https://app.usectrl.dev';

// Icons the site serves from its own origin (docs/public). The names are the
// well-known paths favicon services and iOS request without reading the page,
// so they are not content-hashed and do not live on the files origin.
// favicon.ico and apple-touch-icon.png are drawn from the SVG by
// scripts/gen-favicon.mjs.
export const FAVICON_PATH = '/favicon.svg';
export const FAVICON_ICO_PATH = '/favicon.ico';
export const APPLE_TOUCH_ICON_PATH = '/apple-touch-icon.png';

export const OVERVIEW = `Control Center is a developer operations hub for one person running many streams of work. Tickets, pull requests, agents, conversations, meetings, calendar, pipelines and a personal feed share one place.

- One server, every surface: desktop, web and a paired phone render the same server-owned state. The server owns databases, credentials, external APIs and execution. The phone does not run agents. Optional fleet workers execute leased jobs without owning databases, credentials or budgets.
- Connected work: a ticket is the record. Execution happens in a conversation and its isolated copy-on-write worktree; Windows uses git worktree. In Plan mode the agent delivers a plan in the conversation and nothing runs until you approve it; a conversation's agent can split a task across child conversations.
- Your next action: the inbox groups pull requests and pins approval and failed-sync blockers. Tickets, projects, a command palette and implemented Linear sync keep work connected. Jira and ClickUp are reserved names with no adapter.
- Review with context: commit-range diffs, threads, checks and deployment previews sit beside the work. A review you publish uses your forge account; agent and background publishing use the app identity. Ship, show, ask is advisory, not a mandatory gate.
- The rest of the day: read-only Google Calendar, with RSVP where permitted; server-side meeting recording and transcription, speakers, notes, decisions and action items. Summarization follows recording. RSS reading is personal, not workspace-scoped.
- Your boundaries: per-space propose only, act with approval or act freely profiles operate within permission policies and budgets. A monthly workspace budget, set by an admin, can hold unattended runs and new child conversations once it is reached, while a person's own messages still run. Goals and schedules stop at their cost caps; a pipeline run with a cost cap holds when its spend reaches the cap until the person who started it, or a workspace admin, raises it. An approval prompt without a connected approver is denied.
- Soundscape: generative focus, relax, sleep and rise moods shaped by time and server-fetched weather. The same conditions produce the same piece.
- Solo first: collaboration chrome stays hidden with one human. Members, roles and ephemeral presence layer on when needed.
- Product media: the landing inbox is a silent looping capture of pull requests grouped by review status. Other slots are described placeholders. The separate public demo uses invented data and scripted agents with a locked-down mutating surface.
- Source: https://github.com/SamuelAlev/control-center`;
