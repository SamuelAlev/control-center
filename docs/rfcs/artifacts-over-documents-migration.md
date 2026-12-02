# RFC: Migrating Artifacts (`work_products`) onto Documents & Zanzibar ReBAC

- **Status**: Phase 0 implemented (DB schema v43); Phases 1–4 planned
- **Owner**: Control Center / Documents & Conversations
- **Related packages**: `cc_domain`, `cc_persistence`, `cc_server_core`, `cc_mcp`, `cc_infra`, `control_center`

---

## 1. Summary & Motivation

Control Center originally introduced **Artifacts** (`work_products`) scoped to Spaces/Conversations. With **Document Mode**, Control Center now has a unified, versioned, searchable document store supporting rich **Markdown (`text`)**, interactive **Markdraw whiteboards (`canvas`)**, hierarchical sub-pages, workspace **Zanzibar ReBAC** (`rebac_tuples`), and first-class `@<document>` context injection (including canvas PNG snapshots for vision-capable harness models).

Keeping `work_products` as a parallel persistence model creates duplicated permissions logic, isolated search indexes, and two mental models for saving, sharing, and versioning agent-produced content. This RFC defines a phased, zero-downtime migration to unify Artifacts onto `documents` while preserving every Space/Conversation/Ticket workflow.

---

## 2. Target Architecture

Every workspace artifact becomes a `Document` in the workspace SQLite database:

| Legacy `work_products` concept | Unified `documents` representation |
| --- | --- |
| Markdown / spec / plan artifact | `kind = 'text'`, `artifact_subtype = <subtype>` |
| Structured block artifact | `kind = 'blocks'`, `artifact_subtype = <subtype>` |
| Diagram / visual board artifact | `kind = 'canvas'`, `.markdraw` source + `preview_blob_ref` PNG |
| Space / Conversation / Ticket link | `origin_space_id`, `origin_conversation_id`, `origin_ticket_id` |
| Artifact versions | `document_revisions` + `documents_fts` indexing |
| Visibility & sharing | `rebac_tuples` (`owner`, `editor`, `viewer`, `parent`) |

---

## 3. Phased Rollout

### Phase 0 — Schema & Domain Hooks (Shipped in Schema v43)

Already shipped in Document Mode v1:
- `DocumentKind.blocks` enum variant in `packages/cc_domain/lib/features/documents/domain/value_objects/document_kind.dart`.
- Origin and artifact columns on `documents` table (schema v43 in `packages/cc_persistence`):
  - `origin_space_id` (`TEXT NULL`)
  - `origin_conversation_id` (`TEXT NULL`)
  - `origin_ticket_id` (`TEXT NULL`)
  - `artifact_subtype` (`TEXT NULL`)
- Workspace-scoped **Zanzibar ReBAC** (`rebac_tuples` + `RebacEngine`) supporting `user:<id>`, `agent:<id>`, `team:<id>#member`, `workspace:<id>#member`, and `parent` document inheritance, plus `RebacObject.space` constant hook.

### Phase 1 — Dual-Write & Shadow Read

1. **Dual-write in `WorkProductService`**:
   - Whenever a Space or Conversation creates or updates a legacy artifact, mirror the write idempotently into `DocumentService` with `id = 'wp_<legacyId>'` (or mapped UUID), `originSpaceId`, `originConversationId`, `originTicketId`, and `artifactSubtype`.
   - Seed initial ReBAC tuples automatically:
     - Requesting human (when present): `owner`
     - Producing agent (when agent-authored): `owner` (co-owned, or `editor` per workspace policy)
     - Origin Space visibility: grant `viewer` (or `editor`) to `workspace:<wsId>#member` when the originating Space is workspace-shared; keep private grants to Space participants when the Space is private.
2. **Shadow-read verification**:
   - Compare legacy `WorkProductRepository.get` against `DocumentService.get` in server telemetry; log mismatches without failing client reads.
3. **Rollback**: Disable the dual-write feature flag (`documents_dual_write_artifacts`); legacy `work_products` remains authoritative.

### Phase 2 — Backfill & Unified UI

1. **Idempotent per-workspace backfill**:
   - Run a one-time idempotent migration task per workspace DB (triggered safely at `WorkspaceDatabaseManager.of(workspaceId)` open or background job) copying any `work_products` lacking a matching `documents` row into `documents`, `document_revisions`, `documents_fts`, and `rebac_tuples`.
2. **Space Artifacts Panel switch**:
   - Update Space artifact drawer/tabs to subscribe to `DocumentRepository` filtered by `originSpaceId`.
   - Clicking an artifact opens it inside the shared Document detail view (or inline Space drawer) with full WYSIWYG Markdown editing, Markdraw Canvas editing, version history, and Zanzibar sharing.
3. **Documents Hub provenance**:
   - Show subtle origin badge in `DocumentsHubScreen` (`Space: <name>` / `Ticket: <key>`) for documents with `originSpaceId != null`.

### Phase 3 — Agent MCP Consolidation

1. **Tool convergence**:
   - Point legacy artifact MCP tools (`create_artifact`, `update_artifact`, `read_artifact`, `list_artifacts`) to `DocumentService` under strict `RebacEngine` checks (no implicit workspace-wide exposure for private documents).
   - Keep `list_documents`, `read_document`, `create_document`, `edit_document`, `delete_document` as primary tools; register legacy names as thin compatibility aliases so existing skills and prompts continue working seamlessly.
2. **Script-callable policy**:
   - Preserve explicit decisions in `script_callable_pin_test.dart`; neither legacy nor document tools expand `ModeToolPolicy.directTools` unexpectedly.

### Phase 4 — Legacy Retirement

1. After one full release cycle on Phase 2–3 with zero shadow-read discrepancies:
   - Stop writes to `work_products`.
   - Bump workspace schema version and drop `work_products` / legacy artifact tables in a forward migration after verifying every row has a corresponding `documents` entry.
   - Remove deprecated `WorkProduct*` DAOs, RPC ops, and UI adapters.

---

## 4. Security & Workspace Isolation Guarantees

- **Private-by-default**: Space-derived documents never leak outside their originating Space's principals unless explicitly shared in the Zanzibar modal (`DocumentShareDialog`) or via `workspace:<id>#member`.
- **Workspace isolation**: Every migrated row remains strictly inside its owning workspace SQLite database; no cross-workspace tuple or parent edge is permitted.
- **Permission parity**: Agents remain subject to the exact same `RebacEngine` checks (`view`, `edit`, `share`, `delete`) as human members, and agent-created artifacts co-grant ownership to the initiating human member.
