// Comparison data for /compare/. Single source of truth for two consumers:
// the compare page (matrix + per-tool sections) and llms-full.txt (rendered
// as a markdown table).
//
// Factual accuracy rules: every cell is backed by what the product's own site
// or repo publicly claims (every tool re-checked December 8, 2026; a tool
// with its own later `reviewed` date was checked then). 'partial' means
// the capability exists in a narrower form than this column's full scope —
// the per-tool `notes` explain exactly how. When a product simply doesn't
// document a capability, it gets 'no' rather than a guess. Re-verify before
// editing cells; stale comparison tables are worse than none.
//
// `price` is the vendor's own published entry price, followed by the cheapest
// paid tier when one exists. Model usage may use a separate provider key or
// subscription, or come with a paid plan; no single billing rule fits all tools.

export type CellValue = 'yes' | 'partial' | 'no';

export interface CompareColumn {
  id: string;
  /** Short label for the matrix header. */
  label: string;
}

export interface CompareTool {
  id: string;
  name: string;
  /** Primary source link — the product's own site. */
  url: string;
  /** One-line category, shown under the name. */
  kind: string;
  /** Entry price, then the cheapest paid tier. Short — it renders in a cell. */
  price: string;
  /** 2–3 sentences: what it is, what it's genuinely best at. */
  blurb: string;
  /** "Pick it if …" — the honest case for the competitor. */
  bestFor: string;
  /** Direct answer for the vs-page H1 question, first sentence standalone. */
  verdict?: string;
  /** Where Control Center pulls ahead, for the vs-page. */
  ccEdge?: string;
  cells: Record<string, CellValue>;
  /**
   * Why a given cell is `partial`, keyed by column id — one sentence, read as
   * the continuation of "Partial — ". This is the ONLY place that explanation
   * lives: the hover/focus tooltip and the screen-reader label are both built
   * from it, so a sighted mouse user and a screen-reader user get the same
   * sentence. Every `partial` cell must carry one; `compare.test.ts` fails the
   * build otherwise, because an unexplained ≈ is worse than no cell at all.
   */
  notes?: Record<string, string>;
  /** Nuances and platform caveats for the comparison. */
  footnote?: string;
  /**
   * When this tool's cells were last checked against its own site, if later
   * than `compareReviewed`. Set it on a tool you add or re-check alone; bump
   * `compareReviewed` only after re-checking every tool.
   */
  reviewed?: string;
  /** See `isOpenSourceAlternativeTo`. Set only on a closed-source tool Control Center can replace. */
  openSourceAlternative?: boolean;
}

/**
 * The accessible name for one cell. Cells are glyphs (✓ ≈ —), which carry no
 * text for assistive tech, so every cell renders this alongside as visually
 * hidden text. Kept next to the data so the wording can't drift per page.
 */
export function cellLabel(tool: CompareTool, columnId: string): string {
  const value = tool.cells[columnId];
  if (value === 'yes') return 'Yes';
  if (value === 'no') return 'Not offered';
  const note = tool.notes?.[columnId];
  return note ? `Partial — ${note}` : 'Partial';
}

export const columns: CompareColumn[] = [
  { id: 'openSource', label: 'Free & open source' },
  { id: 'desktop', label: 'Native desktop · mac / win / linux' },
  { id: 'phone', label: 'Phone companion' },
  { id: 'server', label: 'Self-hosted headless server' },
  { id: 'worktrees', label: 'Parallel worktree isolation' },
  // Review=yes requires a linked-repo PR inbox independent of agent chats
  // and worktrees, with in-app review and merge.
  { id: 'review', label: 'Repo-wide PR inbox & merge' },
  { id: 'pipelines', label: 'Pipelines & scheduled triggers' },
  { id: 'meetings', label: 'Meetings & calendar' },
  { id: 'teams', label: 'Multi-user teams' },
];

export const tools: CompareTool[] = [
  {
    id: 'control-center',
    name: 'Control Center',
    url: 'https://usectrl.dev/',
    kind: 'Developer operations deck',
    price: 'Free · self-hosted',
    blurb:
      'One native app for the whole operation: a fleet of agents (built-in runtime plus a Claude Code adapter) across isolated worktrees (copy-on-write where supported), a PR inbox covering open PRs across linked repos regardless of who created them, tickets, DAG pipelines, meetings, calendar, memory and a code graph — with multiplayer roles, presence and per-space autonomy. One cc_server you own; desktop, web and phone as thin clients.',
    bestFor:
      'You want the agents and the operation around them — review, tickets, pipelines, meetings — on one deck you host yourself, on every screen you own.',
    cells: {
      openSource: 'yes',
      desktop: 'yes',
      phone: 'partial',
      server: 'yes',
      worktrees: 'yes',
      review: 'yes',
      pipelines: 'yes',
      meetings: 'yes',
      teams: 'yes',
    },
    notes: {
      phone: 'The phone client is a purpose-built web app you install to the home screen, not a native app from an app store.',
    },
  },
  {
    id: 'conductor',
    name: 'Conductor',
    url: 'https://www.conductor.build/',
    kind: 'macOS workforce manager',
    openSourceAlternative: true,
    price: 'Free · paid plans unlisted',
    blurb:
      'A macOS app from Meta for running Claude Code, Codex, Cursor, OpenCode, Muse Code and Antigravity in parallel, each task in its own workspace and branch with a terminal, diff and GitHub review path. Paid plans add hosted Vercel cloud workspaces, live collaboration, scheduled routines and an API; an iPhone app drives cloud workspaces and can remote-control the Mac.',
    bestFor: 'You want a turnkey Mac workspace for parallel agents, PR review and live collaboration, with optional hosted cloud execution.',
    verdict: 'Conductor and Control Center both run parallel agents in isolated worktrees, review and merge PRs, and offer multiplayer and phone access. Conductor can import an existing PR into a workspace for review; Control Center also lists open PRs from linked repos in a standalone inbox, whether a human or agent opened them, alongside tickets, DAG pipelines, meetings and calendar.',
    ccEdge: 'A repo-wide PR inbox independent of agent workspaces, first-party tickets, DAG pipelines of dependent steps, meetings and calendar, memory and a code graph, plus Windows and Linux desktop clients on a self-hosted, MIT-licensed server. Conductor offers checks, review threads and merge for workspace-linked PRs, including imported ones, but its cloud workspaces run in hosted Vercel sandboxes and its routines run a single prompt.',
    cells: {
      openSource: 'no',
      desktop: 'partial',
      phone: 'partial',
      server: 'no',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      desktop: 'macOS only — there is no Windows or Linux build.',
      phone: 'An iPhone app drives cloud workspaces and, experimentally, a paired Mac’s local workspaces; no Android app is documented.',
      review: 'Can import an existing PR into a workspace and review or merge it there; a standalone inbox for all linked-repo PRs is not documented.',
      pipelines: 'Routines run one agent prompt in a cloud workspace on a schedule, GitHub event or webhook, rather than a DAG of dependent steps.',
    },
    footnote: 'Conductor is part of Meta, and its site publishes no plan prices. The desktop app is macOS-only. Conductor Cloud runs in hosted Vercel sandboxes, with no self-hosted cloud workspaces. Existing PRs can start a workspace; checks, review threads and merge are in that workspace, not a documented repo-wide inbox. Cloud workspaces, live collaboration and routines require a paid plan; the invite-only Team plan adds an admin portal for user roles, and SSO and SCIM are Enterprise features.',
  },
  {
    id: 'paradev',
    name: 'Paradev',
    url: 'https://paradev.com/',
    kind: 'Parallel agent desktop',
    price: 'Free · Pro $20/user/mo',
    blurb:
      'An MIT-licensed desktop app (formerly Superset) for running CLI coding agents in parallel git worktrees. Its PR inbox lists every PR from connected project repositories, including PRs without a workspace, with in-app review and merge. It also offers a headless host server, relay-connected remote hosts, hosted cloud workspaces, iPhone, iPad and Android apps, a CLI/SDK, native tasks with Linear sync, and scheduled or event-triggered automations.',
    bestFor: 'You want high-volume parallel worktrees with an integrated coding and PR review surface, plus optional paid remote access, cloud workspaces and team sharing.',
    verdict: 'Paradev (formerly Superset) and Control Center both manage parallel worktrees, track tasks, and have independent PR inboxes that review and merge PRs from connected repos, whether or not an agent opened them. Paradev is an agent-focused workspace with vendor-relayed remote access and hosted cloud workspaces; Control Center adds dependent pipelines, meetings and calendar on a self-hosted control plane.',
    ccEdge: 'Resumable DAG pipelines, meetings and calendar, memory and a code graph, on a self-hosted server with desktop clients for macOS, Windows and Linux and a phone web app at no charge. Paradev runs agents on your own headless host, but remote access and organization metadata use its service, and its phone apps and remote hosts need the paid Pro plan.',
    cells: {
      openSource: 'yes',
      desktop: 'partial',
      phone: 'yes',
      server: 'partial',
      worktrees: 'yes',
      review: 'yes',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      desktop: 'macOS is the only supported platform; the Linux x64 AppImage is experimental and Windows is planned with no date.',
      server: 'A headless host server owns workspaces and runs, but remote access uses Paradev Relay and account/organization metadata is hosted.',
      pipelines: 'Automations start agent sessions on a schedule or from GitHub, Slack, Linear, Sentry or webhook events, rather than running a DAG of dependent steps.',
    },
    footnote: 'Open source under the MIT License. macOS desktop is supported, Linux AppImage is experimental and Windows is unreleased. Pro is $20/user/month, or $16/user/month billed yearly; it adds the iPhone, iPad and Android apps, remote hosts, automations and shared host access, and Team ($60/user/month) adds hosted cloud workspaces. Its PR list covers every PR from connected GitHub project repos; remote routing uses Paradev Relay.',
  },
  {
    id: 'orca',
    name: 'Orca',
    url: 'https://orca.dev/',
    kind: 'Agent development environment',
    price: 'Free · open source',
    blurb:
      'An MIT-licensed Agent Development Environment for running CLI agents in parallel git worktrees, each with a terminal and browser. Desktop ships for macOS, Windows and Linux with iOS and Android companions. SSH targets or a self-hosted Orca server run the work; the server owns projects and sessions for paired desktop, web and phone clients.',
    bestFor: 'You want a cross-platform agent IDE with browser-per-task isolation, external issue tracking and in-app PR review, without a meeting/calendar deck or scheduled DAG pipelines.',
    verdict: 'Orca and Control Center both offer cross-platform desktop and phone clients, isolated worktrees, self-hosted server state and in-app PR review and merge. Orca can open a worktree from an existing PR for review; Control Center also has an independent PR inbox spanning its linked repos, plus first-party tickets, scheduled DAG pipelines, meeting capture and calendar, and team roles and presence.',
    ccEdge: 'A repo-wide PR inbox without first linking the PR to a worktree, first-party tickets, resumable DAG pipelines, meeting capture transcribed on your own server and calendar, shared agent memory, a code graph and unified action guardrails. Orca can open an existing PR in a worktree, but its documented full review flow centers that worktree, and submitting a review opens GitHub.',
    cells: {
      openSource: 'yes',
      desktop: 'yes',
      phone: 'yes',
      server: 'yes',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'partial',
    },
    notes: {
      review: 'Can open a worktree from an existing GitHub PR or GitLab MR to review its diff, checks and comments and merge it there, with formal review submission on GitHub; a standalone PR inbox is not documented.',
      pipelines: 'Scheduled and event-triggered automations run agent prompts, and an experimental orchestration CLI lets a coordinator agent run a task DAG, but no scheduled pipeline of dependent steps is documented.',
      teams: 'Several paired clients can share a server-owned runtime, but team roles and presence are not documented.',
    },
    footnote: 'GitHub supports inline review, checks, stacks and merge queues; GitLab merge requests use the same worktree review flow with fewer extras. An existing PR can seed a worktree, but full review is centered on that worktree rather than an independent PR inbox. Remote Orca servers (beta) own session state and accept paired desktop, web and phone clients, and the phone companion is in beta. Orca also links GitHub, GitLab, Linear and Jira issues to worktrees; automations run prompts on a schedule or on GitHub, Linear and webhook events, and its Slack, GitHub, Linear and webhook connectors go through Orca Cloud.',
  },
  {
    id: 't3-code',
    name: 'T3 Code',
    url: 'https://t3.codes/',
    kind: 'Multi-harness coding surface',
    price: 'Free · open source',
    blurb:
      'An MIT-licensed control plane for Claude Code, Codex, Grok Build, Antigravity, OpenCode, Kiro, Pi, Muse Code, fx and any ACP agent. Run agents on your own machine or a remote host in separate git worktrees, connect from Electron desktop on macOS, Windows and Linux or from web, iOS and Android, then review and merge pull requests in the app.',
    bestFor:
      'You want a free, multi-harness coding workspace with remote access, phone apps, integrated pull-request review and issue tracking, without meetings, calendar or team roles.',
    verdict:
      'T3 Code and Control Center both run coding agents in isolated worktrees, offer desktop and phone clients, and review and merge pull requests. T3 Code stays close to the coding thread, supports more external agent CLIs, works with external issue trackers and runs opt-in scripted workflows; Control Center adds first-party tickets, a DAG pipeline builder, meetings, calendar and role-based human collaboration.',
    ccEdge:
      'First-party tickets, a resumable DAG pipeline builder, meeting capture and calendar, memory and a code graph, plus human teams with roles and presence. T3 Code is a capable self-hosted coding surface with a headless CLI server, remote clients, an Issues view for GitHub, GitLab, Linear and Jira, scheduled tasks and Labs workflows, but documents no meetings, calendar, memory, code graph or team roles.',
    cells: {
      openSource: 'yes',
      desktop: 'yes',
      phone: 'yes',
      server: 'yes',
      worktrees: 'yes',
      review: 'yes',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'partial',
    },
    notes: {
      pipelines: 'Workflows, an opt-in Labs feature, chain agent and code steps with schedules, webhooks, issue or PR triggers and approvals as TypeScript scripts.',
      teams: 'Guest links (Labs) share one live thread with one browser guest for 24 hours, whose messages wait for host approval; members and roles are not documented.',
    },
    footnote: 'The independent Pull requests page reviews and merges existing project PRs, and a PR can be linked to a chat thread afterward; reviews are not limited to agent-created PRs. Desktop and web carry the full review with comments; the phone apps list pull requests with details, review guides and diffs, and can start a worktree thread on a PR’s branch. Remote access through T3 Connect is free for up to 3 host machines per account.',
  },
  {
    id: 'paperclip',
    name: 'Paperclip',
    url: 'https://paperclip.ing/',
    kind: 'Agent org platform',
    price: 'Free · open source',
    blurb:
      'An MIT-licensed platform that wraps AI agents in a company structure: org charts, per-agent budgets, approvals and goals, with human members and company-scoped roles. Its Node server runs with embedded Postgres; experimental isolated workspaces use git worktrees, routines start tasks on cron or webhook triggers, and tasks can wait on blockers and pass enforced review and approval stages.',
    bestFor: 'You want to run an organization of humans and agents around goals, budgets and staged work, with a web UI rather than a native coding client.',
    verdict: 'Paperclip and Control Center both organize humans and agents, use isolated worktrees and coordinate multi-step work. Paperclip models an agent company with budgets, goals and review gates; Control Center concentrates on the developer operation with a PR review-and-merge cockpit, a DAG pipeline builder, tickets, meetings and desktop and phone clients.',
    ccEdge: 'Native desktop apps and a phone web app, with copy-on-write worktree provisioning where supported, an OS sandbox on macOS, a repo-wide human PR inbox and merge, a DAG pipeline builder, first-party tickets, and meeting capture transcribed on your own server. Paperclip offers optional git worktrees, triggered routines with task dependencies, and human roles; it reviews agent task work in-app and its experimental GitHub review bot can assess eligible PRs, but it has no inbox of other open PRs or in-app merge.',
    cells: {
      openSource: 'yes',
      desktop: 'no',
      phone: 'partial',
      server: 'yes',
      worktrees: 'partial',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      phone: 'The responsive web UI can be installed on a phone as a web app, but there is no native phone app.',
      worktrees: 'Isolated git worktrees are available through an experimental, opt-in workspace setting.',
      review: 'Agent task work is reviewed in-app through workspace diffs and enforced review and approval stages, with no inbox for other open pull requests or in-app PR merge.',
      pipelines: 'Routines start one task on a cron, webhook or API trigger, and tasks can wait on blocker tasks, but no multi-step pipeline is defined up front.',
    },
    footnote: 'Self-hosted as one Node process with embedded Postgres and no required account; a hosted version is on a waitlist. Tasks support blocker dependencies and enforced review and approval stages, routines fire on cron or webhook triggers, and humans can join with company roles. Isolated worktrees are experimental. An optional experimental review bot can score and comment on PRs from any authorized author; human review happens on the agent’s task in Paperclip, and no in-app PR inbox or merge is documented. The UI is web-based and installable as a web app, rather than native desktop or phone apps.',
  },
  {
    id: 'multica',
    name: 'Multica',
    url: 'https://multica.ai/',
    kind: 'PM for human + agent teams',
    price: 'Free · Cloud plans unpublished',
    blurb:
      'A self-hostable project-management platform that assigns issues to coding agents and tracks their runs and review state. A Go backend and local daemon work with 31 agent CLIs; web, Electron desktop on all three platforms and a source-buildable iOS client connect to the same server. GitHub repositories use isolated worktrees by default, while Autopilots start runs on schedules or webhooks.',
    bestFor: 'You want agent assignment and progress tracking inside a PM workflow, with parallel git worktrees and recurring runbooks.',
    verdict: 'Multica and Control Center both assign work to agents in isolated worktrees, chain dependent work and offer human teams. Multica focuses on issue handoffs, blockers, Autopilots and PR status inside project management; Control Center also reviews and merges PRs in-app, runs reusable DAG pipelines from a trigger and includes meetings and calendar.',
    ccEdge: 'An integrated PR review-and-merge cockpit, reusable DAG pipelines that a trigger starts as a whole, meeting capture, calendar, memory and a code graph under an MIT licence. Multica has worktree-isolated runs, issue blockers and scheduled or webhook Autopilots, but its GitHub PR integration is read-only, with no in-app diff review or merge button; merging happens on GitHub or by asking an agent to do it.',
    cells: {
      openSource: 'partial',
      desktop: 'yes',
      phone: 'partial',
      server: 'yes',
      worktrees: 'yes',
      review: 'no',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      openSource: 'The “Multica License” is Apache 2.0 plus a hosted-service ban, a commercial-embedding restriction and a branding requirement, and the server/ee and packages/ee code carries no licence grant — source-available, not OSI open source.',
      phone: 'The iOS/iPadOS client can be built from source and installed on your device; it is not yet on the App Store and there is no Android client.',
      pipelines: 'Autopilots start one issue or run from a cron schedule or webhook, and issue blockers, staged sub-issues and workflow handoffs chain dependent agent work, but there is no reusable DAG pipeline that a trigger starts as a whole.',
    },
    footnote: 'Source-available under the Multica License, not OSI open source; the commercial server/ee and packages/ee code carries no licence grant. Self-hosting is available and Cloud has public sign-up without published prices. GitHub repos use parallel worktrees; the iOS app requires a source build. An issue can link a PR from an authorized repository automatically, or by pasting its URL, and show its status, CI and mergeability; the GitHub integration is read-only and there is no in-app diff review or merge, so review happens on the PR or in agent comments, and an agent can merge when asked.',
  },
  {
    id: 'openclaw',
    name: 'OpenClaw',
    url: 'https://openclaw.ai/',
    kind: 'Personal assistant agent',
    price: 'Free · open source',
    blurb:
      'An MIT-licensed agent gateway for personal or shared team use. Run agents in managed git worktrees on your own host, connect through desktop and phone apps or chat channels, and use persistent memory, skills and scheduled automations. Optional plugins add multi-step workflows and meeting participation; host tools are available by default unless configured policies or sandboxes restrict them.',
    bestFor: 'You want an always-on assistant reached from chat or first-party clients, with coding worktrees and optional automation plugins alongside everyday tasks.',
    verdict: 'OpenClaw and Control Center both self-host agent work, offer desktop and phone clients, managed git worktrees, scheduled workflows and multi-user access. OpenClaw spans chat channels, personal tasks and optional plugins, and tracks each session’s own PRs; Control Center focuses on a developer operation with a repo-wide PR inbox, first-party tickets, dependent pipelines and a meetings/calendar workspace.',
    ccEdge: 'A repo-wide PR inbox with human review and merge, first-party tickets, a built-in DAG pipeline builder, meeting capture transcribed on your own server and a calendar UI, with unified action guardrails. OpenClaw already offers managed worktrees, team roles, durable workflows and meeting plugins, but those workflows are assembled around a general-purpose agent gateway.',
    cells: {
      openSource: 'yes',
      desktop: 'yes',
      phone: 'yes',
      server: 'yes',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'partial',
      teams: 'yes',
    },
    notes: {
      review: 'Each session’s Control UI lists its own pull requests with diffs, checks and Create PR, and an agent can merge on request, but there is no repo-wide PR inbox.',
      pipelines: 'Automations run agent turns on schedules or webhooks, and an optional Lobster plugin runs step pipelines with approval gates; there is no built-in DAG pipeline editor.',
      meetings: 'Optional Meet, Teams, Slack huddle and Zoom plugins join calls and save notes to a Meetings page; Google Meet can read Calendar events, but there is no calendar UI.',
    },
    footnote: 'Native desktop companions cover macOS, Windows and Linux, and iOS/Android apps include chat as well as device-node features. Managed git worktrees can use filesystem acceleration; optional plugins add multi-step flows and meeting participation. Multi-user mode supports operator roles and live presence within one shared gateway trust domain. The GitHub plugin reads public PRs linked in chat; session PRs get diffs, checks, Create PR and agent-run merge in the Control UI, but there is no linked-repo PR inbox.',
  },
  {
    id: 'hermes',
    name: 'Hermes Agent',
    url: 'https://hermesagent.com/',
    kind: 'Self-improving personal agent',
    price: 'Free · Plus from $20/mo',
    blurb:
      'Nous Research’s MIT-licensed agent grows skills from experience and recalls prior conversations. Its CLI, desktop app and browser Webapp support messaging channels, parallel git worktrees, a Kanban board with task dependencies and scheduled jobs; optional Microsoft Teams integration processes meeting transcripts. Linux desktop runs from source rather than a published installer.',
    bestFor: 'You want a self-improving assistant you can also put to work on repository tasks in separate worktrees, with chat, Kanban and scheduled jobs.',
    verdict: 'Hermes Agent and Control Center both support parallel git worktrees, task handoffs and scheduled work. Hermes centers a learning personal agent with a Kanban engineering workflow; Control Center centers a multi-user developer operation with in-app PR review and merge, first-party tickets, a DAG pipeline builder and an integrated meetings/calendar workspace.',
    ccEdge: 'A repo-wide PR inbox with human review and merge, first-party tickets, a general-purpose DAG pipeline builder, meeting capture transcribed on your own server and calendar, and self-hosted workspace roles with presence. Hermes has a desktop diff pane and a CLI-powered agent that can review existing PRs, but no documented in-app PR inbox or merge action.',
    cells: {
      openSource: 'yes',
      desktop: 'partial',
      phone: 'partial',
      server: 'yes',
      worktrees: 'yes',
      review: 'no',
      pipelines: 'partial',
      meetings: 'partial',
      teams: 'partial',
    },
    notes: {
      desktop: 'Packaged desktop bundles cover Apple Silicon macOS and Windows; on Linux the desktop app runs from a source install or a self-built AppImage because no download page lists Linux AppImages yet.',
      phone: 'A phone can use the gateway Webapp in a browser or messaging channels and Android/Termux runs the CLI, but the official mobile apps are not yet in app stores.',
      pipelines: 'Cron and webhook jobs plus Kanban parent/child dependencies support engineering handoffs, rather than a general-purpose DAG pipeline builder.',
      meetings: 'An optional Microsoft Teams/Graph pipeline processes meeting transcripts and recordings, not a general integrated meetings and calendar workspace.',
      teams: 'A self-hosted gateway can admit several people with admin or user command permissions; owner/admin/member roles exist only in the hosted Hermes Business plan, and presence is not documented.',
    },
    footnote: 'Free MIT-licensed software you can self-host; Nous Plus ($20/month), Super ($100/month) and Ultra ($200/month) add hosted model/tool credits and one always-on Hermes Cloud agent. Git worktrees and a Kanban board support parallel engineering; desktop diffs can create PRs, while a separate agent can review any accessible PR using gh and post feedback. Neither is a native repo-wide PR inbox with merge. Phone use is through web or chat; Microsoft Teams meeting ingestion needs Graph credentials.',
  },
  {
    id: 'goose',
    name: 'Goose',
    url: 'https://goose-docs.ai/',
    kind: 'Extensible agent & workflow runner',
    price: 'Free · open source',
    blurb:
      'The Apache-2.0 general-purpose agent from the Linux Foundation’s Agentic AI Foundation, created by Block, with desktop apps on macOS, Windows and Linux, a CLI, 70+ MCP extensions and 85+ model providers. Subagents and recipes can coordinate parallel work, and a headless goose serve backend lets you drive it from another machine.',
    bestFor: 'You want an extensible coding agent with MCP tools, reusable recipes and delegated work, without a built-in worktree fleet or PR merge cockpit.',
    verdict: 'Goose and Control Center both run coding agents and can coordinate multiple tasks. Goose is an extensible local-first agent with recipes, subagents and remote access; Control Center owns a worktree-isolated fleet and the surrounding PR review, tickets, pipelines and meetings.',
    ccEdge: 'Isolated worktrees (copy-on-write where supported), a repo-wide PR inbox with review and merge, first-party tickets, a DAG pipeline builder, meetings, a phone web app and human team roles on a multi-user server. Goose can post an AI summary on pull requests through a documented GitHub Actions workflow, but has no documented in-app PR inbox or merge surface.',
    cells: {
      openSource: 'yes',
      desktop: 'yes',
      phone: 'partial',
      server: 'partial',
      worktrees: 'no',
      review: 'no',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'no',
    },
    notes: {
      phone: 'The iOS app cannot pair with goose Desktop, so phone access is an experimental Telegram gateway or a source-build-only browser client.',
      server: 'goose serve runs headless as a remote backend for goose Desktop behind one shared secret key, with no per-user accounts.',
      pipelines: 'Scheduled recipes and subagent orchestration support recurring workflows, rather than a first-party configurable DAG pipeline board.',
    },
    footnote: 'Desktop apps cover all three platforms; goose serve can run headlessly as a remote backend for goose Desktop, and the iOS app cannot pair with it. Recipes schedule and coordinate work, while subagents run parallel tasks. Goose can summarize pull requests in a comment through a configured GitHub Actions workflow, but no native worktree-isolated fleet, in-app PR inbox/merge or authenticated multi-user roles are documented.',
  },
  {
    id: 'grok-build',
    name: 'Grok Build',
    url: 'https://grok.com/product/build',
    kind: 'AI coding agents + editor',
    price: 'Free · Plus $8 · Premium $30/mo',
    blurb:
      'SpaceX’s AI editor and agents app (formerly Cursor), with local git worktrees for parallel agent runs, hosted cloud agents, and self-hosted execution workers attached to personal My Machines accounts. Automations react to schedules, repository events, Slack and Linear; iOS can review and merge a teammate’s PR, and the Origin per-repo PR surface is in early beta.',
    bestFor: 'You want an AI editor with parallel agent runs and cloud-backed orchestration, including code execution on your own attached machines.',
    verdict: 'Grok Build (formerly Cursor) and Control Center overlap on parallel worktrees, automation, team workflows and PR review. Grok Build remains the editor and runs its agent loop in the cloud even when execution uses your machine; Control Center is a self-hosted developer operation for tickets, dependent pipelines, meetings and review.',
    ccEdge: 'A self-owned control plane, first-party tickets, a DAG pipeline builder, an integrated meetings/calendar workspace and shared agent memory. Grok Build has local worktrees, cloud automations, mobile PR merge and an early-beta Origin review surface, but even on your own machines its agent loop runs in Grok Build’s cloud; it is not an on-prem product.',
    cells: {
      openSource: 'no',
      desktop: 'yes',
      phone: 'partial',
      server: 'partial',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'partial',
      teams: 'yes',
    },
    notes: {
      phone: 'The native app is iPhone and iPad only, on Premium and above; Android uses a browser PWA.',
      server: 'Personal My Machines can run file edits and commands on your hardware; team-shared pools require Enterprise, and the agent loop runs in Grok Build’s cloud.',
      review: 'Origin’s early-beta repository PR list reviews existing GitHub-mirrored PRs, but merging mirrored PRs there is not explicitly documented; iOS’s agent-oriented inbox can review and merge a teammate’s PR.',
      pipelines: 'Cloud automations use schedules, repository events, webhooks and integrations, rather than a general-purpose DAG builder.',
      meetings: 'The official Google Calendar plugin reads schedules and manages events, but there is no documented first-party meetings and calendar workspace.',
    },
    footnote: 'Plans run through The X Subscription: Plus ($8/month) leaves out cloud agents, automations, Origin and the iOS app, which start at Premium ($30/month). Local git worktrees support parallel runs; My Machines attaches personal hardware for execution while Grok Build runs the agent loop. Teams seats start at $30/user/month with shared team context, while team-shared execution pools require Enterprise. iOS can review and merge a teammate’s PR (Android uses the browser PWA). Origin’s early-beta PR list reviews mirrored GitHub PRs, but its docs do not explicitly confirm merging those mirrors. Automations use schedules and event triggers; the Google Calendar plugin handles events rather than an integrated meetings workspace.',
  },
  {
    id: 'codex',
    name: 'OpenAI Codex',
    url: 'https://openai.com/codex/',
    kind: 'Cloud and local coding agent',
    price: 'Free · Go $8/mo',
    blurb:
      'OpenAI’s coding agent, available in the ChatGPT desktop app, an open-source CLI, IDE extensions, Codex Cloud and the ChatGPT phone app. The desktop app runs parallel chats in git worktrees, runs tasks on recurring schedules, and has a Code Review inbox for pull requests assigned to you or your team, or authored by you; GitHub, Slack and Gmail event triggers run from ChatGPT on the web and mobile. It is strongest at handing long tasks to cloud or local agents and steering them from any device.',
    bestFor: 'You want OpenAI’s models in a polished agent app that runs parallel local and cloud tasks, included in a ChatGPT plan you may already pay for.',
    verdict: 'OpenAI Codex and Control Center both run parallel agents in git worktrees, offer desktop and phone clients, schedule work and support teams. Codex is OpenAI’s agent across desktop, CLI, IDE and cloud; Control Center is a self-hosted operation around agents, with a repo-wide PR inbox and merge, tickets, DAG pipelines, meetings and calendar.',
    ccEdge: 'A server you host that owns all state for a whole team, a PR inbox covering every open PR in linked repos with merge in the app, first-party tickets, DAG pipelines of dependent steps, meetings and calendar, under an MIT licence for the whole product. Codex documents review of PRs assigned to you or your team, or authored by you, without in-app merge, and its desktop app, cloud and IDE extension are proprietary.',
    cells: {
      openSource: 'partial',
      desktop: 'yes',
      phone: 'yes',
      server: 'partial',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      openSource: 'The Codex CLI, SDK and app-server are Apache-2.0 on GitHub, but the ChatGPT desktop and phone apps, the IDE extension and Codex Cloud are proprietary.',
      server: 'The open-source app-server can run on your own machine or an SSH host and keep threads there, but it serves one user’s desktop app or CLI rather than a shared team server.',
      review: 'The desktop Code Review inbox lists PRs assigned to you or your team, or authored by you, and can comment, approve or request changes; merging is not documented.',
      pipelines: 'Scheduled tasks rerun one prompt on a recurring schedule, or on GitHub, Slack and Gmail events from ChatGPT web and mobile only, rather than a pipeline of dependent steps.',
    },
    footnote: 'The desktop app covers macOS 14+ (Apple Silicon or Intel), Windows and Linux (preview); phone control works with Mac or Windows hosts. Free and Go include Codex in the desktop app only; the web, CLI, IDE extension and iOS start at Plus ($20/mo). Code Review in the desktop app covers PRs assigned to you or your team, or authored by you, and merge from the app is not documented. Business ($20/user/mo billed annually) adds the shared workspace and roles.',
  },
  {
    id: 'claude-code',
    name: 'Claude Code',
    url: 'https://code.claude.com/',
    kind: 'Agentic coding tool',
    price: 'Pro $20/mo',
    blurb:
      'Anthropic’s coding agent. It runs in the terminal, VS Code and JetBrains, the Claude desktop app, the web and the Claude phone app, and every surface shares one engine. Desktop runs parallel sessions in git worktrees, cloud scheduled tasks and dynamic workflows automate recurring and multi-agent work, and Remote Control drives a session on your own machine from a phone or browser.',
    bestFor: 'You want a deeply configurable agent (CLAUDE.md, skills, hooks, MCP, subagents) that you can move between terminal, desktop, web and phone.',
    verdict: 'Claude Code and Control Center both run parallel sessions in git worktrees, offer desktop and phone clients and support teams. Claude Code is Anthropic’s agent itself; Control Center can run Claude Code through its adapter and adds the operation around it: a repo-wide PR inbox and merge, tickets, DAG pipelines, meetings and calendar on a server you host.',
    ccEdge: 'An MIT-licensed, self-hosted server that owns all state, a PR inbox covering every open PR in linked repos, first-party tickets, a DAG pipeline builder, meetings and calendar, and a choice of agent runtimes including Claude Code itself. Claude Code is proprietary, its remote and cloud sessions are coordinated through Anthropic’s service, and it has no in-app inbox of other open PRs.',
    cells: {
      openSource: 'no',
      desktop: 'yes',
      phone: 'yes',
      server: 'partial',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      server: 'Remote Control server mode keeps sessions on your own machine, and Team and Enterprise self-hosted environments (public beta) run cloud sessions on your own runners, but both are coordinated through Anthropic’s hosted control plane.',
      review: 'Desktop shows CI status and can turn on GitHub auto-merge for PRs opened in a session, and Team or Enterprise Code Review comments on GitHub PRs, but there is no in-app inbox of other open PRs.',
      pipelines: 'Cloud scheduled tasks trigger on schedules, API calls or GitHub events, and dynamic workflows run Claude-written scripts of multi-agent steps, but there is no builder for a pipeline of dependent steps.',
    },
    footnote: 'Desktop covers macOS and Windows, with Linux in beta on Debian-based distributions only. Claude Code needs Pro ($20/mo, or $17/mo billed yearly) or higher, or a Console API account for the CLI and IDE extensions. Code Review and self-hosted environments (public beta) require Team or Enterprise, role-based permissions are Enterprise-only, and cloud scheduled tasks are in research preview.',
  },
  {
    id: 'devin',
    name: 'Devin',
    url: 'https://devin.ai/',
    kind: 'Autonomous cloud engineer',
    price: 'Free · Pro $20/mo',
    blurb:
      'Cognition’s autonomous coding agent. Each cloud session runs in its own VM, takes work from Slack, Linear or GitHub (Jira on Enterprise), tests its changes in a browser and opens the PR. Devin Desktop is an IDE with a command center for local and cloud agents, and there is a CLI, Devin Review, schedule and event automations and multi-stage Dynamic Workflows.',
    bestFor: 'You want a hosted engineer that turns tickets and alerts into tested PRs on Cognition’s VMs, with an AI review and merge surface.',
    verdict: 'Devin and Control Center both run parallel isolated agent sessions, review and merge pull requests, automate on schedules and events and support teams. Devin is a hosted engineer whose cloud sessions run their agent loop in Cognition’s cloud, alongside local agents in Devin Desktop and the CLI; Control Center runs on a server you host, with a repo-wide PR inbox, first-party tickets, DAG pipelines, meetings and calendar.',
    ccEdge: 'A free, MIT-licensed server you host that owns the agent loop and all state, a PR inbox listing every open PR in linked repos, first-party tickets, a DAG pipeline builder, and a built-in meetings and calendar workspace with a phone companion. Devin keeps the agent loop and session queue in its cloud even when Outposts runs execution on your machines, and its native phone app is waitlist-only.',
    cells: {
      openSource: 'no',
      desktop: 'yes',
      phone: 'partial',
      server: 'partial',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'partial',
      teams: 'yes',
    },
    notes: {
      phone: 'A native Devin Mobile app is waitlist-only early access, so today the phone path is the installable web app.',
      server: 'Outposts runs session execution on machines you operate, but the agent loop and the session queue stay in Devin’s cloud.',
      review: 'A standalone Review list covers PRs you authored, are assigned or were asked to review (other PRs by URL), with review and merge; a list of every open PR in linked repos is not documented.',
      pipelines: 'Automations start sessions on schedules and events, and Dynamic Workflows run Devin-written multi-stage scripts, rather than a configurable pipeline builder.',
      meetings: 'Marketplace MCP servers for Google and Microsoft 365 calendars and Granola meeting notes give sessions schedule and notes access, but there is no first-party meetings and calendar workspace.',
    },
    footnote: 'Free, Pro and Max are single-user; members, roles and SSO start at Teams ($80/mo), and custom roles, SCIM and Dedicated Deployment are Enterprise. Outposts runs execution on your machines while the agent loop stays in Cognition’s cloud. Devin Mobile is waitlist-only, and the Jira and Microsoft Teams integrations are Enterprise-only.',
  },
  {
    id: 'openhands',
    name: 'OpenHands',
    url: 'https://openhands.dev/',
    kind: 'Open-source agent platform',
    price: 'Free · Teams $500/mo',
    blurb:
      'All Hands AI’s MIT-licensed coding-agent platform. Agent Canvas, a browser workspace, runs parallel conversations, can drive Claude Code or Codex, and schedules automations, all on the Agent Server and Automation Server you host. The same stack powers a free hosted Cloud tier and a self-hosted commercial edition that adds organizations, roles and SSO.',
    bestFor: 'You want a model-agnostic, MIT-licensed agent workspace and automation server you can run yourself, with a Python SDK to build your own agents.',
    verdict: 'OpenHands and Control Center are both MIT-licensed, self-hosted and run parallel agent conversations in isolated worktrees with scheduled automations. OpenHands is an agent platform and SDK with a browser workspace; Control Center adds native desktop apps, a phone web app, a repo-wide PR inbox with review and merge, tickets, a DAG pipeline builder, meetings and calendar.',
    ccEdge: 'Native desktop apps and a phone companion, a PR inbox with in-app review and merge, first-party tickets, a DAG pipeline builder, meetings and calendar, and team roles without a commercial edition. OpenHands reviews PRs through an automation template rather than an inbox, its desktop app is an early preview, and organizations and roles need the Teams or Enterprise edition.',
    cells: {
      openSource: 'yes',
      desktop: 'partial',
      phone: 'partial',
      server: 'yes',
      worktrees: 'yes',
      review: 'no',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'partial',
    },
    notes: {
      desktop: 'A desktop app for macOS, Windows and Linux exists only as an early preview with an unsigned macOS build; the main client is a browser app.',
      phone: 'The mobile-friendly web app can be installed to a home screen and reached over Tailscale or ngrok, but there is no native phone app.',
      pipelines: 'Schedule and webhook automations can run scripts that coordinate several agent conversations, rather than a configurable pipeline of dependent steps.',
      teams: 'Organizations with Member, Admin and Owner roles are a commercial feature of the Teams and Enterprise editions; the open-source edition is single-user.',
    },
    footnote: 'Agent Canvas and its servers are MIT and free; organizations, roles and SSO need the self-hosted Teams ($500/mo for 10 users) or Enterprise edition. The desktop app is an early preview with an unsigned macOS build, and phones use the installable web app over Tailscale or ngrok. The open-source edition has one shared identity rather than user accounts.',
  },
  {
    id: 'github-copilot',
    name: 'GitHub Copilot',
    url: 'https://github.com/features/copilot',
    kind: 'GitHub-native coding agent',
    price: 'Free · Pro $10/mo',
    blurb:
      'GitHub’s own coding agent, Copilot in the cloud, runs delegated tasks in GitHub-hosted cloud sandboxes, on GitHub Actions runners or on a Linux host you register, and the Copilot app also runs local sessions in their own git worktrees. A cloud-sandbox session can be started and steered from github.com, GitHub Mobile, the Copilot CLI, VS Code or the Copilot app, then resumed from any of the others. It is strongest where the work already lives on GitHub: issues, PR review, and scheduled or event-triggered automations.',
    bestFor: 'You want a hosted agent that is built into GitHub, with no infrastructure to run, steerable from desktop, web and phone.',
    verdict: 'GitHub Copilot and Control Center both run parallel isolated agent sessions, review pull requests, offer desktop and phone clients and support teams. Copilot’s cloud agent lives on GitHub’s infrastructure and needs a paid plan; Control Center is free and self-hosted, works with github.com, gitlab.com and Bitbucket Cloud, and adds tickets, DAG pipelines, meetings and calendar.',
    ccEdge: 'A free, MIT-licensed server you host that owns sessions and state for the whole team, one workspace across github.com, gitlab.com and Bitbucket Cloud, first-party tickets, a DAG pipeline builder of dependent steps, and meetings and calendar. Copilot runs cloud sessions on GitHub-hosted infrastructure, and its automations run a single agent task per trigger.',
    cells: {
      openSource: 'no',
      desktop: 'yes',
      phone: 'yes',
      server: 'no',
      worktrees: 'yes',
      review: 'partial',
      pipelines: 'partial',
      meetings: 'no',
      teams: 'yes',
    },
    notes: {
      review: 'The Copilot app lists pull requests with diff review and review submission, but merges only through Agent Merge, which hands the merge to a Copilot session.',
      pipelines: 'Automations run one cloud-agent task on a schedule, repository event or API call, rather than a pipeline of dependent steps.',
    },
    footnote: 'Copilot in the cloud needs a paid plan (Pro $10/mo and up) or Copilot Student; Copilot Free has limited chat and agent use, the CLI and the Copilot app. Self-hosted runners only execute GitHub Actions-based sessions, cloud sandboxes are GitHub-hosted, and Copilot’s cloud features are not available on GitHub Enterprise Server, although the Copilot app and CLI can sign in to it. Pull requests are reviewed and merged on GitHub itself, or reviewed in the Copilot app and merged there through Agent Merge. Automations work only in private or internal repositories.',
  },
  {
    id: 'terminals',
    name: 'Plain terminals',
    url: 'https://code.claude.com/docs',
    kind: 'The baseline',
    price: 'Free · provider plan extra',
    blurb:
      'Multiple terminal windows and checkouts are the familiar starting point for parallel coding agents. You manage branches, worktrees, provider access and review by hand, without a shared operations view.',
    bestFor: 'You prefer your existing CLI and are willing to manage worktrees, reviews and context yourself.',
    cells: {
      openSource: 'partial',
      desktop: 'yes',
      phone: 'no',
      server: 'no',
      worktrees: 'partial',
      review: 'no',
      pipelines: 'no',
      meetings: 'no',
      teams: 'no',
    },
    notes: {
      openSource: 'Many terminal emulators and coding agents are open source, but the terminal and agent you choose may be proprietary.',
      worktrees: 'Git supports separate worktrees out of the box, but you create and manage each worktree manually.',
    },
    footnote: 'Terminals cost nothing; the agent may need a provider subscription or usage-based billing. Open-source terminal and agent options exist. You can create git worktrees by hand, but terminals have no built-in worktree orchestration, unified review surface or shared state.',
  },
];

/**
 * Tools that get a dedicated `/compare/<id>/` page (one per competitor) and a
 * footer link. Control Center itself and the terminals baseline don't.
 */
export const vsTools = tools.filter((t) => t.id !== 'control-center' && t.id !== 'terminals');

/** Whether a tool has its own `/compare/<id>/` page. */
export function hasVsPage(tool: CompareTool): boolean {
  return tool.id !== 'control-center' && tool.id !== 'terminals';
}

/**
 * Outbound link for a tool with UTM attribution, so the destination's
 * analytics can see the referral. Only actual competitors are tagged —
 * Control Center itself and the terminals baseline stay clean — and
 * llms-full.txt keeps using `tool.url` (AI surfaces get clean links).
 */
export function trackedUrl(tool: CompareTool): string {
  if (tool.id === 'control-center' || tool.id === 'terminals') return tool.url;
  const url = new URL(tool.url);
  url.searchParams.set('utm_source', 'usectrl.dev');
  url.searchParams.set('utm_medium', 'referral');
  url.searchParams.set('utm_campaign', 'compare');
  return url.toString();
}

/** Intro copy reused by the page and llms-full.txt. Answer-first by design. */
export const compareSummary =
  'Control Center’s PR inbox lists any open PR from a linked repo, including human-authored PRs, for in-app review and merge — no agent conversation required. Paradev and T3 Code also have independent PR lists; Conductor and Orca can import existing PRs into workspaces for review. Beyond PRs, Control Center combines parallel agents, tickets, dependent pipelines, meetings and calendar on a self-hosted server with desktop and phone clients. Pick the workflow and ownership model you need.';

/** Scope of the review column, shared by HTML and machine-readable pages. */
export const reviewScopeNote =
  'For PRs, ✓ means an inbox for any open PR in a linked repo, with review and merge in app; no agent chat or worktree is required. ≈ means the flow is workspace-bound, early-beta or otherwise narrower — not necessarily restricted to agent-created PRs.';

/** Standing caveat for the price column: model access varies by vendor and plan. */
export const priceNote =
  'Prices are each vendor’s published starting point for the tool. Model access may need your own provider key or subscription, or may be included in a paid plan; compare those costs separately.';

/** When the cells above were last checked against each product's site. */
export const compareReviewed = 'December 8, 2026';

/** When [tool]'s own cells were last checked. */
export const reviewedOn = (tool: CompareTool): string => tool.reviewed ?? compareReviewed;

/**
 * Whether [tool]'s vs-page presents Control Center as an open-source
 * alternative to it. Opt-in per tool (`openSourceAlternative`), and only
 * honest when both hold: the tool is not open source at all, and Control
 * Center does the same job (a parallel-agent workspace), so someone could
 * switch. An editor or a vendor's own hosted agent overlaps without being
 * replaced; those pages keep the plain comparison.
 */
export const isOpenSourceAlternativeTo = (tool: CompareTool): boolean =>
  tool.openSourceAlternative === true && tool.cells.openSource === 'no';
