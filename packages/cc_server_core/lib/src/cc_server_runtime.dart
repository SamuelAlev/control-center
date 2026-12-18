import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_connect_core/cc_connect_core.dart'
    show
        ConnectOAuthLane,
        GitHubReviewCommentInput,
        GitHubReviewEvent,
        GitHubReviewStatus,
        GitHubTokenScope,
        connectMaxReviewBodyLength,
        connectMaxReviewCommentBodyLength,
        connectMaxReviewCommentsPerReview,
        connectMaxReviewRequestBytes;
import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        AuthException,
        DocumentPermissionDeniedException,
        NeedsSignInException,
        NetworkException,
        NotFoundException,
        UserDto,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart'
    show reviewSpaceName;
import 'package:cc_domain/core/domain/entities/role_definition.dart';
import 'package:cc_domain/core/domain/entities/server_audit_entry.dart';
import 'package:cc_domain/core/domain/entities/user_activity_entry.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/identity_events.dart';
import 'package:cc_domain/core/domain/events/messaging_events.dart';
import 'package:cc_domain/core/domain/events/workspace_events.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/ports/credential_broker_port.dart';
import 'package:cc_domain/core/domain/ports/media_render_port.dart'
    show MediaRenderRequest;
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart'
    show AccountPoolOrder, RunCredentialReason;
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/services/activity_logger.dart';
import 'package:cc_domain/core/domain/services/memory_access_policy.dart';
import 'package:cc_domain/core/domain/services/user_mention_parser.dart';
import 'package:cc_domain/core/domain/services/webhook_secret_vault.dart';
import 'package:cc_domain/core/domain/value_objects/account_pool.dart';
import 'package:cc_domain/core/domain/value_objects/agent_commit_attribution.dart'
    show agentCommitAttributionSettingKey, resolveAgentCommitAttribution;
import 'package:cc_domain/core/domain/value_objects/agent_question_metadata.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/agents/domain/services/budget_policy_service.dart';
import 'package:cc_domain/features/agents/domain/services/orphan_run_reaper.dart';
import 'package:cc_domain/features/chat_bridge/domain/value_objects/chat_provider.dart';
import 'package:cc_domain/features/dispatch/domain/context/conversation_summarizer.dart';
import 'package:cc_domain/features/dispatch/domain/isolation/path_lock_manager.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_memory_context_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/evals/domain/services/starter_suites.dart';
import 'package:cc_domain/features/fleet/domain/value_objects/worker_capabilities.dart';
import 'package:cc_domain/features/governance/domain/services/agent_presence_service.dart';
import 'package:cc_domain/features/governance/domain/services/approval_workflow_service.dart';
import 'package:cc_domain/features/governance/domain/services/budget_evaluation_listener.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:cc_domain/features/governance/domain/services/runtime_state_gc_sweeper.dart';
import 'package:cc_domain/features/guardrails/domain/entities/guard_decision.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart'
    show McpToolView;
import 'package:cc_domain/features/mcp/domain/services/mode_tool_guard.dart';
import 'package:cc_domain/features/meetings/domain/value_objects/voice_model_paths.dart';
import 'package:cc_domain/features/memory/domain/services/fact_extraction.dart';
import 'package:cc_domain/features/memory/domain/services/memory_consolidation_service.dart';
import 'package:cc_domain/features/memory/domain/usecases/extract_memory_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/harmonize_memory_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/promote_facts_to_policy_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/record_memory_fact_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/supersede_fact_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/supersede_policy_use_case.dart';
import 'package:cc_domain/features/memory/domain/value_objects/memory_domain_scope.dart';
import 'package:cc_domain/features/memory/domain/value_objects/system_memory_domains.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/services/peer_delegation_guards.dart';
import 'package:cc_domain/features/messaging/domain/services/space_factory.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_domain/features/notifications/domain/entities/notification_feed_item.dart';
import 'package:cc_domain/features/orchestration/domain/services/orchestration_proposal_validator.dart';
import 'package:cc_domain/features/orchestration/domain/services/orchestration_run_listener.dart';
import 'package:cc_domain/features/orchestration/domain/usecases/cancel_orchestration_use_case.dart';
import 'package:cc_domain/features/orchestration/domain/usecases/save_orchestration_revision_use_case.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show PipelineEnginePort, pipelineArmedByOf;
import 'package:cc_domain/features/pipelines/domain/services/agent_run_task_completer.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_cost_rollup_listener.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_scheduler_service.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_resume_listener.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_trigger_dispatcher.dart';
import 'package:cc_domain/features/pipelines/domain/services/sub_pipeline_resume_listener.dart';
import 'package:cc_domain/features/pr_review/domain/entities/github_profile_activity.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_publisher_port.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_provider.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_lifecycle_repository.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_deduplicator.dart';
import 'package:cc_domain/features/pr_review/domain/services/pr_change_signals.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_guidelines.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_suppression_matcher.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_walkthrough_parser.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pr_search_query.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_cohort.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/remote_control/domain/services/pairing_payload.dart';
import 'package:cc_domain/features/remote_control/domain/services/remote_pairing_lifecycle.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_display.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_egress_settings.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_image_settings.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart';
import 'package:cc_domain/features/sandboxing/domain/services/sandbox_exec_grant_service.dart';
import 'package:cc_domain/features/settings/domain/entities/claude_account.dart';
import 'package:cc_domain/features/settings/domain/services/branch_template_resolver.dart';
import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart'
    show SkillOrigin;
import 'package:cc_domain/features/skills/domain/ports/skill_source_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scanner.dart';
import 'package:cc_domain/features/subscriptions/subscriptions.dart';
import 'package:cc_domain/features/teams/domain/services/team_routing_service.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/services/project_service.dart';
import 'package:cc_domain/features/ticketing/domain/services/stranded_ticket_reconciler.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_link_service.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_domain/features/ticketing/domain/sync/multi_vendor_ticket_sync_coordinator.dart';
import 'package:cc_domain/features/ticketing/domain/sync/ticket_sync_engine.dart';
import 'package:cc_harness/loop.dart';
import 'package:cc_harness/provider.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_mcp/cc_mcp.dart';
import 'package:cc_mcp_client/cc_mcp_client.dart';
import 'package:cc_natives/cc_natives.dart'
    show
        FffFileSearch,
        GrammarManager,
        MeetingDiarizationService,
        RiftClient,
        SherpaOnnxTranscriber,
        nativeLibDirEnvVar,
        nativeLibraryCandidates,
        inferenceLibraryBaseName,
        inferenceLibraryLoads,
        initializeRhttp,
        resolveInferenceLibraryPath,
        platformLibraryFileName,
        raiseOpenFileLimit,
        setPreferredInferenceLibPath;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/repositories/cron_execution_ledger_impl.dart';
import 'package:cc_persistence/repositories/db_mode_resolver.dart';
import 'package:cc_persistence/repositories/team_activity_repository_impl.dart';
import 'package:cc_persistence/repositories/webhook_delivery_repository_impl.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteControlCrypto;
import 'package:cc_server_core/src/activity_log_persister.dart';
import 'package:cc_server_core/src/agent_action_blocked_publisher.dart';
import 'package:cc_server_core/src/agent_awaiting_input_publisher.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/backfill_embeddings_use_case.dart';
import 'package:cc_server_core/src/backup/workspace_restore_invalidation.dart';
import 'package:cc_server_core/src/backup_archive.dart';
import 'package:cc_server_core/src/catalog/connect_ops.dart';
import 'package:cc_server_core/src/catalog/github_app_ops.dart';
import 'package:cc_server_core/src/catalog/github_profile_cache.dart';
import 'package:cc_server_core/src/catalog/notification_feed_visibility.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/pr_repo_visibility.dart';
import 'package:cc_server_core/src/catalog/repo_forge_read.dart';
import 'package:cc_server_core/src/catalog/repo_link_ops.dart'
    show VerifyRepoLink;
import 'package:cc_server_core/src/catalog/rig_access.dart';
import 'package:cc_server_core/src/catalog/space_folder_wiring.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:cc_server_core/src/catalog/workspace_connect_ops.dart';
import 'package:cc_server_core/src/cc_server_config.dart';
import 'package:cc_server_core/src/chat/chat_connector.dart';
import 'package:cc_server_core/src/chat/chat_provider_plugin.dart';
import 'package:cc_server_core/src/chat/file_chat_connection_store.dart';
import 'package:cc_server_core/src/chat/slack_chat_provider_plugin.dart';
import 'package:cc_server_core/src/chat/slack_connect.dart';
import 'package:cc_server_core/src/code_graph/pipeline_code_index_run_reporter.dart';
import 'package:cc_server_core/src/code_graph_tree_service.dart';
import 'package:cc_server_core/src/code_mode/server_code_mode_wiring.dart';
import 'package:cc_server_core/src/collab/checker_listener.dart';
import 'package:cc_server_core/src/collab/takeover_service.dart';
import 'package:cc_server_core/src/connect/connect_client.dart';
import 'package:cc_server_core/src/connect/connect_settings.dart';
import 'package:cc_server_core/src/connect/credential_offboarding.dart';
import 'package:cc_server_core/src/connect/embedded_connect.dart';
import 'package:cc_server_core/src/connect/github_manifest_service.dart';
import 'package:cc_server_core/src/connect/github_sign_in_lane.dart';
import 'package:cc_server_core/src/connect/google_sign_in_lane.dart';
import 'package:cc_server_core/src/connect/install_key_rotation.dart';
import 'package:cc_server_core/src/connect/klipy_gifs.dart';
import 'package:cc_server_core/src/connect/linear_clients.dart';
import 'package:cc_server_core/src/connect/linear_sign_in_lane.dart';
import 'package:cc_server_core/src/connect/sign_in_service.dart';
import 'package:cc_server_core/src/connect/slack_sign_in_lane.dart';
import 'package:cc_server_core/src/connection/network_runtime.dart';
import 'package:cc_server_core/src/connection/server_descriptor_service.dart';
import 'package:cc_server_core/src/context/context_inspection_service.dart';
import 'package:cc_server_core/src/dao_activity_log_reader.dart';
import 'package:cc_server_core/src/dao_code_graph_repository.dart';
import 'package:cc_server_core/src/dao_newsfeed_repository.dart';
import 'package:cc_server_core/src/dao_pr_lifecycle_repository.dart';
import 'package:cc_server_core/src/demo/demo_forge_access.dart';
import 'package:cc_server_core/src/demo/demo_hooks.dart';
import 'package:cc_server_core/src/demo/demo_limits.dart';
import 'package:cc_server_core/src/demo/demo_meeting_service.dart';
import 'package:cc_server_core/src/demo/demo_review_service.dart';
import 'package:cc_server_core/src/demo/demo_world.dart'
    show kDemoPipelineIds;
import 'package:cc_server_core/src/documents/document_owner_handover.dart';
import 'package:cc_server_core/src/dotenv.dart';
import 'package:cc_server_core/src/environments/server_environment_adapters.dart';
import 'package:cc_server_core/src/evals/skill_evaluation_rpc_ops.dart';
import 'package:cc_server_core/src/evals/skill_evaluation_service.dart';
import 'package:cc_server_core/src/file_secrets_store.dart';
import 'package:cc_server_core/src/forge/agent_push_repo_check.dart';
import 'package:cc_server_core/src/forge/forge_audit.dart';
import 'package:cc_server_core/src/forge/forge_automation_request_policy.dart';
import 'package:cc_server_core/src/forge/forge_automation_tokens.dart';
import 'package:cc_server_core/src/forge/forge_client_cache.dart';
import 'package:cc_server_core/src/forge/forge_credentials.dart';
import 'package:cc_server_core/src/forge/forge_link_check.dart';
import 'package:cc_server_core/src/forge/forge_person_token_check.dart';
import 'package:cc_server_core/src/forge/forge_provider_factories.dart';
import 'package:cc_server_core/src/forge/forge_repo_pins.dart';
import 'package:cc_server_core/src/forge/forge_repo_unlink.dart';
import 'package:cc_server_core/src/forge/forge_viewer_probe.dart';
import 'package:cc_server_core/src/forge/github_clients.dart';
import 'package:cc_server_core/src/forge/github_push_ancestry.dart';
import 'package:cc_server_core/src/forge/github_rest.dart';
import 'package:cc_server_core/src/forge/github_scoped_broker.dart';
import 'package:cc_server_core/src/forge/person_forge_access.dart';
import 'package:cc_server_core/src/forge/repo_access_registry.dart';
import 'package:cc_server_core/src/forge/skill_source_github.dart';
import 'package:cc_server_core/src/google_calendar_server.dart';
import 'package:cc_server_core/src/guard_audit_sink.dart';
import 'package:cc_server_core/src/harness_model_override_cache.dart';
import 'package:cc_server_core/src/identity/agent_commit_identities.dart';
import 'package:cc_server_core/src/identity/approval_escalation_sweeper.dart';
import 'package:cc_server_core/src/identity/audit_stream_sink.dart';
import 'package:cc_server_core/src/identity/caching_workspace_membership_repository.dart';
import 'package:cc_server_core/src/identity/commit_signing_keys.dart';
import 'package:cc_server_core/src/identity/github_login_directory.dart';
import 'package:cc_server_core/src/identity/identity_bootstrap.dart';
import 'package:cc_server_core/src/identity/managed_policy_service.dart';
import 'package:cc_server_core/src/identity/oidc_service.dart';
import 'package:cc_server_core/src/identity/provider_app_settings.dart';
import 'package:cc_server_core/src/identity/provider_token.dart'
    show RefreshUnavailable;
import 'package:cc_server_core/src/identity/saml_service.dart';
import 'package:cc_server_core/src/identity/scim_service.dart';
import 'package:cc_server_core/src/identity/server_identity_store.dart';
import 'package:cc_server_core/src/identity/sso_settings_service.dart';
import 'package:cc_server_core/src/identity/user_credentials_store.dart';
import 'package:cc_server_core/src/identity/workspace_github_app_settings.dart';
import 'package:cc_server_core/src/identity/workspace_invite_service.dart';
import 'package:cc_server_core/src/identity/workspace_provider_app_settings.dart';
import 'package:cc_server_core/src/local_rpc_server.dart';
import 'package:cc_server_core/src/mcp_servers/mcp_server_run_access.dart';
import 'package:cc_server_core/src/mcp_servers/mcp_server_secrets.dart';
import 'package:cc_server_core/src/mcp_servers/workspace_mcp_servers.dart';
import 'package:cc_server_core/src/media_proxy_guard.dart'
    show pinnedPermittedConnection;
import 'package:cc_server_core/src/meeting_alert_sweep.dart';
import 'package:cc_server_core/src/models/managed_model_control.dart';
import 'package:cc_server_core/src/models/selectable_voice_model_control.dart';
import 'package:cc_server_core/src/notification_feed_recorder.dart';
import 'package:cc_server_core/src/orphaned_wait_sweep.dart';
import 'package:cc_server_core/src/paired_device_registry_watch.dart';
import 'package:cc_server_core/src/pipelines/control_plane_caller.dart';
import 'package:cc_server_core/src/pipelines/pipeline_authoring_service.dart';
import 'package:cc_server_core/src/pipelines/pipeline_run_control_service.dart';
import 'package:cc_server_core/src/pipelines/schedule_control_service.dart';
import 'package:cc_server_core/src/plan_studio/plan_document_approval_service.dart';
import 'package:cc_server_core/src/plan_studio/plan_drift_service.dart';
import 'package:cc_server_core/src/plan_studio/plan_estimate_service.dart';
import 'package:cc_server_core/src/pr_review/agent_pr_marker.dart';
import 'package:cc_server_core/src/pr_review/agent_pr_requesters.dart';
import 'package:cc_server_core/src/pr_review/agent_pull_request_comment_service.dart';
import 'package:cc_server_core/src/pr_review/agent_pull_request_service.dart';
import 'package:cc_server_core/src/pr_review/agent_run_pull_request_scope.dart';
import 'package:cc_server_core/src/pr_review/bot_review_verdicts.dart';
import 'package:cc_server_core/src/pr_review/github_pr_conversation_bridge.dart';
import 'package:cc_server_core/src/pr_review/github_pr_conversation_gateway.dart';
import 'package:cc_server_core/src/pr_review/github_pr_feedback_actions.dart';
import 'package:cc_server_core/src/pr_review/multi_forge_open_pr_fetch.dart';
import 'package:cc_server_core/src/pr_review/open_pr_polling_service.dart';
import 'package:cc_server_core/src/pr_review/pr_conversation_polling_service.dart';
import 'package:cc_server_core/src/pr_review/pr_reminder_sweep.dart';
import 'package:cc_server_core/src/pr_review/pr_space_provisioning.dart';
import 'package:cc_server_core/src/pr_review/pr_space_seam.dart';
import 'package:cc_server_core/src/pr_review/review_axis_service.dart';
import 'package:cc_server_core/src/pr_review/review_cohort_service.dart';
import 'package:cc_server_core/src/pr_review/review_diagram_service.dart';
import 'package:cc_server_core/src/pr_review/stale_review_watcher.dart';
import 'package:cc_server_core/src/process_environment_guard.dart';
import 'package:cc_server_core/src/push/web_push_repository.dart';
import 'package:cc_server_core/src/push/web_push_service.dart';
import 'package:cc_server_core/src/push/web_push_transport.dart';
import 'package:cc_server_core/src/relay/remote_relay_host.dart';
import 'package:cc_server_core/src/remote_rpc_catalog.dart';
import 'package:cc_server_core/src/repo_ide_data_service.dart';
import 'package:cc_server_core/src/repo_path_guard.dart';
import 'package:cc_server_core/src/repo_workspace_index.dart';
import 'package:cc_server_core/src/review_fix_dispatch.dart';
import 'package:cc_server_core/src/rig_event_listener.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:cc_server_core/src/run_log_reader.dart';
import 'package:cc_server_core/src/runtime/boot_run_recovery.dart';
import 'package:cc_server_core/src/runtime/claude_session_runtime.dart';
import 'package:cc_server_core/src/runtime/host_execution.dart';
import 'package:cc_server_core/src/runtime/review_impact_payloads.dart';
import 'package:cc_server_core/src/runtime/server_exposure.dart';
import 'package:cc_server_core/src/runtime/server_extra_ops.dart';
import 'package:cc_server_core/src/runtime/server_fleet_wiring.dart';
import 'package:cc_server_core/src/runtime/server_goal_wiring.dart';
import 'package:cc_server_core/src/runtime/server_learning_wiring.dart';
import 'package:cc_server_core/src/runtime/server_native_preflight.dart';
import 'package:cc_server_core/src/runtime/server_peer_tools_wiring.dart';
import 'package:cc_server_core/src/runtime/server_skill_evaluation_wiring.dart';
import 'package:cc_server_core/src/runtime/server_unattended_wiring.dart';
import 'package:cc_server_core/src/runtime/server_wake_queue_wiring.dart';
import 'package:cc_server_core/src/runtime/server_wake_rules_wiring.dart';
import 'package:cc_server_core/src/server_boot_refusal.dart';
import 'package:cc_server_core/src/server_mcp_client_control.dart';
import 'package:cc_server_core/src/server_mcp_control.dart';
import 'package:cc_server_core/src/server_mcp_registry.dart';
import 'package:cc_server_core/src/server_pipeline_executor.dart';
import 'package:cc_server_core/src/skill_analysis_run_reporter.dart';
import 'package:cc_server_core/src/skill_analysis_service.dart';
import 'package:cc_server_core/src/skill_quarantine_guard.dart';
import 'package:cc_server_core/src/skill_reverify_service.dart';
import 'package:cc_server_core/src/space_provisioning_row_writers.dart';
import 'package:cc_server_core/src/space_provisioning_service.dart';
import 'package:cc_server_core/src/space_stack_service.dart';
import 'package:cc_server_core/src/spaces/run_control_service.dart';
import 'package:cc_server_core/src/spaces/space_control_service.dart';
import 'package:cc_server_core/src/telemetry/server_analytics.dart';
import 'package:cc_server_core/src/ticket_sync_webhook_handler.dart';
import 'package:cc_server_core/src/webhook_delivery_service.dart';
import 'package:cc_server_core/src/workspace_run_teardown.dart';
import 'package:cc_server_core/src/workspace_storage_alerts.dart';
import 'package:cc_server_core/src/workspaces/live_workspaces.dart';
import 'package:cc_server_core/src/workspaces/workspace_logo.dart';
import 'package:cc_server_core/src/write_ledger_adapter.dart';
import 'package:meta/meta.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:rhttp/rhttp.dart';
import 'package:uuid/uuid.dart';

part 'runtime/cc_server_instance.dart';
part 'runtime/server_boot_logging.dart';
part 'runtime/server_boot_sweeps.dart';
part 'runtime/server_commit_identity_wiring.dart';
part 'runtime/server_forge_wiring.dart';
part 'runtime/server_github_wiring.dart';
part 'runtime/server_helpers.dart';
part 'runtime/server_pr_space_wiring.dart';
part 'runtime/server_provider_app_wiring.dart';
part 'runtime/server_review_studio_wiring.dart';
part 'runtime/server_review_wiring.dart';
part 'runtime/server_rig_wiring.dart';
part 'runtime/server_space_stack_wiring.dart';
part 'runtime/server_viewer_activity_wiring.dart';
part 'runtime/server_warm_up_wiring.dart';
part 'runtime/server_workspace_connect_wiring.dart';

/// Diagnostics via [CcHostLog]. Secrets (device PSKs, provider app identity,
/// per-user credentials, SSO) share one [FileSecretsStore] under the data dir.
///
/// [harnessCredentialStore]: LLM credentials for the harness (env by default;
/// desktop may pass a keychain store).
/// [demoBuilder]: public DEMO boot (provider-/execution-free, seeded). Builder
/// not [DemoWiring] because it needs runtime internals created mid-boot.
/// Demo has no `--demo` flag — fixtures would ship in every desktop binary, and
/// env-gated lockdown can be un-demoed by mistake. Only `apps/cc_demo_server`
/// passes this; `apps/cc_server` never references it (tree-shaken out).
/// [connectHost]: builds the embedded `/connect` mount when
/// `CC_SERVER_CONNECT_HOST=on` (only `apps/cc_server` links the service).
Future<CcServer> runCcServer({
  List<String> args = const [],
  ProviderCredentialStore? harnessCredentialStore,
  DemoWiringBuilder? demoBuilder,
  EmbeddedConnectFactory? connectHost,
}) async {
  // Every run this process starts begins after this (the boot reaper's floor).
  final bootStartedAt = DateTime.now();
  // Provider secrets come from the `.env` file or the settings UI, never the
  // exported environment every child and parent process can read. Checked on
  // the REAL environment, before the file is layered in.
  refuseExportedProviderSecrets(Platform.environment);
  // The process environment with the working directory's `.env` layered under
  // it, resolved ONCE: every credential the boot reads comes from this map, so
  // a value set in the file behaves exactly like an exported one. A real
  // environment variable always wins over the file.
  final serverEnv = environmentWithDotenv();
  // An unusable CC_CONNECT_URL ends the boot with its reason instead of
  // failing every Connect lane at its call site.
  ConnectSettings.checkEnvironment(serverEnv);
  final config = CcServerConfig.resolve(args, environment: serverEnv);
  // The data dir holds the identity seed, the secrets file and every database:
  // owner-only (0700) before anything in it is created or opened, or no boot.
  secureDataDirectory(config.dataDir);
  // Every required native, before a log, a database or anything else in the
  // data dir is written: a broken install is refused untouched (exit 78).
  await refuseMissingNatives(config.dataDir);
  _configureBootLogging(config);
  // macOS starts a process at 256 open files. Databases, sockets, watchers and
  // the git children the IDE polls start reach that in ordinary use, and every
  // spawn then fails with "Too many open files". Raise the soft limit to the
  // hard one before anything opens.
  final fileLimit = raiseOpenFileLimit();
  if (fileLimit != null && fileLimit.after != fileLimit.before) {
    CcHostLog.info(
      'cc_server: open file limit raised from ${fileLimit.before} to '
      '${fileLimit.after}',
    );
  }

  // Before anything is looked up or started: a server launched from Finder,
  // launchd or systemd has a PATH with nothing its owner installed on it
  // (Homebrew, a version manager, `~/.local/bin`). Ask the owner's own shell
  // once; every child environment and program lookup uses the answer.
  await adoptShellSearchPath();

  // Load the headless rhttp native library BEFORE any HTTP client exists:
  // every `createHttpClient()` (and every cc_infra client built on one) rides
  // the patched rhttp runtime, which must be resolved and initialized
  // explicitly — there is no fallback transport. Idempotent per isolate.
  //
  // `appSupportRoot` is the SAME data dir the native preflight above resolves
  // the other libs against (buildNativeRequirements(dataDir: config.dataDir)),
  // so a staged `librhttp.*` is found where the preflight also looks:
  // cc_natives never guesses the host's storage layout, the caller owns it.
  await _bootStep(
    'initializing the HTTP runtime',
    () => initializeRhttp(appSupportRoot: config.dataDir),
  );

  // models.dev catalog for the built-in harness: supplies per-model
  // reasoning support (effort clamping), USD pricing and context-window size.
  // Cached under the data dir — never a bundled snapshot. Boot reads the
  // disk cache only so a first-run fetch cannot hold the ready banner; the
  // background refresh fills an empty cache after listen. The demo does not
  // dial models.dev (`allowNetwork: false`).
  //
  // The cache is megabytes of JSON. Its load starts here, decoding on its
  // own isolate, and is collected where the wiring first needs it, so it
  // overlaps the database open instead of following it.
  final modelsDevSource = FileModelsDevSource(
    cacheFilePath: p.join(config.dataDir, 'models_dev', 'api.json'),
    allowNetwork: demoBuilder == null,
  );
  final modelCatalogService = ModelCatalogService(source: modelsDevSource);
  final modelCatalogLoad = modelCatalogService.ensureLoaded().then<Object?>(
    (_) => null,
    onError: (Object e) => e,
  );

  // Persistence is two halves. `global.db` holds only server-wide state (the
  // workspace registry, identity, the newsfeed, the fleet queue) and is the ONLY
  // database boot opens — it stays small, so opening it is cheap however much
  // history the workspaces accumulate. Each workspace's own file opens lazily on
  // first touch, through the manager and pays its own migrations, trigger
  // install and corruption check then.
  //
  // This is also the workspace-isolation boundary: a `WorkspaceDatabase` does
  // not declare another workspace's tables, so a cross-workspace read is a
  // compile error rather than a missing WHERE clause.
  final globalDb = GlobalDatabase.atDataDir(
    config.dataDir,
    onWarn: (tag, message) => CcHostLog.warning('$tag: $message'),
    onError: (tag, message) => CcHostLog.error('$tag: $message'),
  );
  await openGlobalDatabaseOrRefuse(
    globalDb,
    globalDatabasePath(config.dataDir),
  );
  final storageAlerts = WorkspaceStorageAlerts(
    DaoServerNoticeRepository(globalDb),
    log: CcHostLog.error,
  );
  final workspaceDbs = WorkspaceDatabaseManager(
    dataDir: config.dataDir,
    global: globalDb,
    onWarn: (tag, message) => CcHostLog.warning('$tag: $message'),
    onError: (tag, message) => CcHostLog.error('$tag: $message'),
    onIntegrityFailure: (workspaceId, finding) =>
        unawaited(storageAlerts.report(workspaceId, finding)),
    // A workspace that nobody is watching and nobody is querying does not
    // keep its isolate, page cache and mapping. The open workspace stays:
    // its live watches hold the file, so the next action does not pay a
    // reopen.
    idleAfter: const Duration(seconds: 45),
  );
  // Every cross-workspace read in the server goes through this one helper, so
  // the complete list of things that legitimately span workspaces (dashboards,
  // startup reconcilers, retention) is enumerable rather than diffuse.
  final crossWorkspace = CrossWorkspaceQueries(workspaceDbs);
  // Anything an agent was waiting on before this instant died with the
  // previous process; see `sweepOrphanedWaits` below.
  final bootedAt = DateTime.now();
  // ONE secrets store shared by every consumer (bootstrap provisioning, the
  // `pairing.*` ops that MINT new device PSKs and the LocalRpcServer that
  // AUTHENTICATES them). FileSecretsStore caches the on-disk map in memory, so
  // separate instances would diverge — a PSK minted via the catalog's instance
  // would be invisible to the server's authenticator (auth would silently fail
  // and a freshly-paired client could never connect).
  final secrets = FileSecretsStore(dataDir: config.dataDir);
  // Webhook tokens and ticket-sync webhook secrets live in that store, never
  // in a database row; one instance, so the route key is minted once.
  final webhookSecrets = WebhookSecretVault(secrets);
  final eventBus = DomainEventBus();
  storageAlerts.listen(eventBus);

  // The Ed25519 keypair + relay room minted at first boot. Its fingerprint is
  // the server's identity across every path (loopback, LAN, tunnel, relay) —
  // clients pin it on first pair (TOFU) and the auth handshake proves it per
  // connection. Loaded before anything advertises the server.
  final serverIdentity = await ServerIdentityStore.load(
    config.dataDir,
    serverName: config.serverName,
  );
  CcHostLog.info(
    'Server identity: ${serverIdentity.serverName} '
    '(${serverIdentity.serverId}) fp=${serverIdentity.fingerprint.substring(0, 12)}…',
  );
  final descriptorService = ServerDescriptorService(
    config: config,
    identity: serverIdentity,
    // Known from the signature, long before the wiring itself is assembled —
    // and the descriptor is built here, so this is the only place it can come
    // from.
    isDemo: demoBuilder != null,
  );
  // The network runtime (mDNS + tunnel + relay usage) starts after the RPC
  // server binds; the catalog's `connectivity.*` ops resolve it lazily
  // through this holder.
  final networkRuntimeHolder = _Late<NetworkRuntime>();
  final takeoverHolder = _Late<TakeoverService>();

  // The in-memory awareness hub: humans publish via `presence.update`,
  // agents are synthesized below, `presence.watch` fans the roster out per
  // workspace. NEVER persisted (the awareness rule).
  final presenceHub = PresenceHub()..start();
  // A username, display name or avatar change reaches the roster's cached
  // names through the one event every profile writer publishes.
  eventBus.on<UserProfileChanged>().listen(
    (change) => presenceHub.renameUser(change.userId, change.displayName),
  );

  // First boot mints the server owner (first-user-is-admin; headless takes
  // the OS account name as its handle) and records it; later boots reuse the
  // record. Runs BEFORE any RPC surface accepts connections so every session
  // resolves a real principal.
  // This is also where `global.db` actually opens: it is lazy, so the first
  // query pays for its migrations + `beforeOpen`. The install id is loaded first
  // because every workspace file created afterwards is stamped with it (that is
  // what lets an exported workspace be recognised as foreign on import).
  final ownerUserId = await _bootStep(
    'opening database + identity bootstrap',
    () async {
      await workspaceDbs.loadInstallId();
      // A deleted workspace has no database: its id is refused from here on,
      // and anything an earlier process left under it is removed.
      await workspaceDbs.loadDeletedWorkspaces();
      for (final id in await workspaceDbs.removeFilesOfDeletedWorkspaces()) {
        CcHostLog.warning('removed files left under deleted workspace $id');
      }
      return IdentityBootstrap(
        global: globalDb,
        workspaces: workspaceDbs,
        environment: serverEnv,
        eventBus: eventBus,
        log: CcHostLog.info,
      ).run();
    },
  );
  // Database files nobody claims are reported, never adopted or deleted: an
  // unclaimed file is either a failed import or a registry that lost a row and
  // both want a human rather than a silent decision.
  //
  // CROSS-WORKSPACE BY DESIGN: this is a boot-time sweep of the workspaces
  // DIRECTORY against the registry — it is looking for files that belong to no
  // workspace, which is the one question CrossWorkspaceQueries cannot answer
  // (it fans out over REGISTERED ids, so an orphan is invisible to it).
  for (final orphan in await workspaceDbs.orphanedDatabaseFiles()) {
    CcHostLog.warning('Orphaned workspace database (no registry row): $orphan');
  }
  final userRepository = DaoUserRepository(globalDb.userDao);
  // Per-user GitHub tokens (PRD 14 §10), namespaced inside the SAME secrets
  // file so there is exactly one on-disk secret map + in-memory cache. Backs
  // both the `credentials.*` ops and the per-run token override in dispatch.
  final userCredentials = UserCredentialsStore(secrets);
  // Wrapped in a read-through cache: membership is resolved on the hot path of
  // every workspace-scoped call (role gate on `repo/call`, again on
  // `sub/subscribe`, again on `tools/call`) and per emission of every
  // membership-scoped stream, all serialized on the one shared DB connection.
  // The wrapper is also the mutation chokepoint, so invalidation is exact —
  // see its doc for why that is structural rather than event-based.
  final membershipRepository = CachingWorkspaceMembershipRepository(
    DaoWorkspaceMembershipRepository(workspaceDbs),
  );
  final inviteRepository = DaoWorkspaceInviteRepository(
    workspaceDbs,
    globalDb.workspaceRouteDao,
  );
  final userActivityRepository = DaoUserActivityRepository(workspaceDbs);
  final serverAuditRepository = DaoServerAuditRepository(
    globalDb.serverAuditDao,
  );
  final userPreferencesRepository = DaoUserPreferencesRepository(
    globalDb.userPreferenceDao,
  );
  // Workspace-scoped settings (branch naming, agent/model defaults, default
  // sandbox capabilities, data-sharing policy) — the mirror of the per-user
  // store one scope up. Holds the manager, never a resolved DAO.
  final workspaceSettingsRepository = DaoWorkspaceSettingsRepository(
    workspaceDbs,
  );
  // Install-wide settings: what any process on this HOST may do. One scope
  // above the workspace, because one host serves every workspace.
  final serverSettingsRepository = DaoServerSettingsRepository(
    globalDb.serverSettingDao,
  );
  final inviteService = WorkspaceInviteService(
    invites: inviteRepository,
    members: membershipRepository,
    users: userRepository,
    eventBus: eventBus,
  );
  // Approval routing (per-workspace policy + escalation): unanswered gates
  // escalate requesting-user → admins → owner on the policy's timeout, with
  // the escalation attributed in the approval thread.
  final approvalEscalation = ApprovalEscalationSweeper(
    approvals: DaoApprovalRepository(workspaceDbs),
    workspaces: DaoWorkspaceRepository(
      globalDb.workspaceRegistryDao,
      workspaceDbs,
    ),
    members: membershipRepository,
    escalations: DaoApprovalEscalationRepository(workspaceDbs),
    // Durable policy home (a `caches` row was retention-pruned after 21
    // quiet days — a security control must not garbage-collect itself).
    policies: DaoApprovalRoutingPolicyRepository(workspaceDbs),
    workflow: ApprovalWorkflowService(
      repository: DaoApprovalRepository(workspaceDbs),
    ),
    eventBus: eventBus,
    onError: (message) => CcHostLog.warning('approval routing: $message'),
  )..start();
  // Optional OIDC SSO, configured in Settings → Server: JIT user
  // provisioning + group-claim role mapping; a solo operator never sees it.
  //
  // SSO services are ALWAYS constructed (an admin can enable them from the
  // settings UI without a restart); `SsoSettingsService.loadAndApply` below
  // is what decides whether they are live — DB row first, `CC_*` env seed
  // on first boot.
  Future<({String deviceId, String psk})> ssoMintDevice(
    String userId,
    String label,
  ) async {
    final deviceId = const Uuid().v4();
    final psk = RemoteControlCrypto.generatePsk();
    await globalDb.pairedDeviceDao.upsert(
      PairedDevicesTableCompanion(
        id: Value(deviceId),
        userId: Value(userId),
        label: Value(label),
        platform: const Value('web'),
        pskRef: const Value('file'),
        status: const Value(PairedDeviceStatus.active),
        expiresAt: Value(
          DateTime.now().add(RemotePairingLifecycle.credentialLifetime),
        ),
      ),
    );
    await secrets.writePsk(deviceId, psk);
    return (deviceId: deviceId, psk: psk);
  }

  final oidcService = OidcService(
    // Boots disabled; `ssoSettings.loadAndApply` pushes the saved row in.
    config: const OidcConfig(
      issuer: '',
      clientId: '',
      defaultRole: WorkspaceRole.member,
      groupRoleMap: {},
      groupsClaim: 'groups',
    ),
    users: userRepository,
    members: membershipRepository,
    workspaces: DaoWorkspaceRepository(
      globalDb.workspaceRegistryDao,
      workspaceDbs,
    ),
    mintDevice: ssoMintDevice,
    eventBus: eventBus,
  );
  final samlService = SamlService(
    // Boots disabled; `ssoSettings.loadAndApply` pushes the saved row in.
    config: const SamlConfig(
      idpMetadataXml: '',
      defaultRole: WorkspaceRole.member,
      groupRoleMap: {},
    ),
    users: userRepository,
    members: membershipRepository,
    workspaces: DaoWorkspaceRepository(
      globalDb.workspaceRegistryDao,
      workspaceDbs,
    ),
    mintDevice: ssoMintDevice,
    eventBus: eventBus,
  );
  final ssoSettings = SsoSettingsService(
    connections: DaoSsoConnectionRepository(globalDb.ssoConnectionDao),
    secrets: secrets,
    settings: globalDb.serverSettingDao,
    saml: samlService,
    oidc: oidcService,
    // Tunnel origin > publicUrl > loopback — the canonical HTTP origin the
    // settings screen shows SCIM/SP-metadata URLs under.
    canonicalOrigin: () async =>
        descriptorService.describe().then((d) => d.bulkHttpBase),
  );
  await ssoSettings.loadAndApply();
  // Control Center Connect: the optional broker that runs browser sign-ins.
  // Its signed `/v1/config` decides which lanes it offers; everything is off
  // until the owner picks a mode (or `CC_CONNECT_URL` pins one).
  final connectSettings = ConnectSettings(
    secrets: secrets,
    settings: globalDb.serverSettingDao,
    environment: serverEnv,
  );
  // The SERVER's own app identity (GitHub App, Google, Linear) and the browser
  // sign-in that mints a USER's own credential: neither is the other's
  // fallback. The own apps apply only while no Connect is chosen.
  final providerApps = ProviderAppSettings(
    secrets: secrets,
    settings: globalDb.serverSettingDao,
    ownAppsActive: connectSettings.serverOwnAppsActive,
  );
  connectSettings.addListener(providerApps.connectChoiceChanged);
  await providerApps.loadAndApply(env: serverEnv);
  final workspaceGitHub = WorkspaceGitHubAppSettings(
    secrets: secrets,
    install: providerApps,
  );
  workspaceGitHub.addDeletionListener(webhookSecrets.deleteForWorkspace);
  // A workspace's own Google, Linear and Klipy apps (else the lanes above).
  final workspaceProviderApps = WorkspaceProviderAppSettings(secrets);
  final connectClient = ConnectClient(settings: connectSettings);
  // Every browser sign-in (GitHub, Google, Linear, Linear app, Slack), own
  // app or Connect. Lanes register once their stores exist below.
  final providerSignIn = ProviderSignInService(connect: connectClient);
  // "Create my GitHub App": the manifest round trip runs straight between
  // the owner's browser, GitHub and this server.
  final githubManifest = GitHubManifestService(apps: providerApps);
  // The embedded Connect (`CC_SERVER_CONNECT_HOST=on`): the same service the
  // standalone image runs, mounted under `/connect` and closed by default.
  // A misconfigured mount fails the boot rather than serving an open broker.
  final embeddedConnect = demoBuilder != null || connectHost == null
      ? null
      : await connectHost(environment: serverEnv, publicUrl: config.publicUrl);
  // Server-owner gate for the `sso.*` ops. SSO decides who may authenticate
  // to the whole server, so it carries the SAME authority as every other
  // install-wide setting (`ServerAuthority.serverOwner`): the recorded
  // server owner, nobody else. This used to be a second, looser definition —
  // "owns at least one live workspace" — which let anyone who could create a
  // workspace rewrite who may sign in to the entire install and regenerate
  // the SCIM token. One install, one operator identity, one definition.
  Future<bool> isServerOwner(String userId) async => userId == ownerUserId;

  // SCIM 2.0 (RFC 7644): the IdP-driven lifecycle half of SSO — user pushes
  // and, critically, DEPROVISIONING (device revocation + membership removal,
  // live within seconds via the existing device watch). Bearer-token gated;
  // unreachable-behind-NAT deployments simply never receive pushes (JIT
  // provisioning still works — that is the documented split).
  final scimService = ScimService(
    verifyScimToken: ssoSettings.verifyScimToken,
    users: userRepository,
    members: membershipRepository,
    devices: globalDb.pairedDeviceDao,
    secrets: secrets,
    eventBus: eventBus,
  );

  // The headless server hosts the embedding model exactly like the desktop: an
  // on-disk ONNX model managed by [EmbeddingModelManager]. The model is
  // FORCE-INSTALLED at boot (see the model warm-up next to the code-server
  // warm-up below) — models are the ONLY artifacts the server downloads at
  // runtime; the native libraries ship inside the bundle. The
  // [EmbeddingService] is constructed up front and threaded into every
  // consumer (memory / code-graph / conversation repos + the MCP search
  // tools); each guards on `isReady`, which flips on via
  // [EmbeddingService.updatePaths] the moment the boot download finishes — no
  // restart. The `sqlite_vector` extension is already loaded in
  // openServerDatabase, so the KNN queries work once vectors exist on disk.
  final paths = CcPaths(config.dataDir);
  final embeddingModelManager = EmbeddingModelManager(paths: paths);
  // Inference native load path (no Flutter plugin here): `CC_NATIVE_LIB_DIR`
  // (desktop Frameworks when spawned), else data dir, else this binary's bundle.
  //
  // One path for embeddings and speech — `libcc_inference` statically links
  // sherpa-onnx + one ONNX Runtime; no sibling dylib.
  //
  // Resolve by FILE STAT, never `DynamicLibrary.open` (JIT hosts used to hang
  // opening sherpa at boot). Real load is lazy on the worker isolate; null
  // refused the boot at the native preflight above.
  final inferenceLibPath = resolveInferenceLibraryPath(
    appSupportRoot: config.dataDir,
  );
  // The preferred path for THIS (main) isolate's users — diarization + VAD.
  // Worker isolates (decode, embedder) are handed it explicitly, since Dart
  // statics do not cross isolate boundaries.
  setPreferredInferenceLibPath(inferenceLibPath);
  final embeddingService = EmbeddingService(
    modelInfo: embeddingModelManager.model,
    libPath: inferenceLibPath,
  );
  // Pick up an already-installed model immediately at boot.
  embeddingService.updatePaths(await embeddingModelManager.resolve());

  final ticketRepository = DaoTicketRepository(
    workspaceDbs,
    globalDb.workspaceRouteDao,
  );
  final projectRepository = DaoProjectRepository(workspaceDbs);
  final ticketWorkflow = TicketWorkflowService(
    repository: ticketRepository,
    eventBus: eventBus,
    onWarn: (m) => CcHostLog.warning('TicketWorkflowService: $m'),
    // The two guards that used to be declared-but-unwired (TODO(prd22)):
    // the delegate's effective autonomy must not exceed the delegator's and
    // an exhausted delegator budget refuses new delegation.
    resolveEffectiveAutonomy:
        ({
          required String workspaceId,
          required String agentId,
          String? spaceId,
        }) async {
          if (spaceId == null || spaceId.isEmpty) {
            return AutonomyLevel.actWithApproval;
          }
          final stored = await workspaceDbs
              .of(workspaceId)
              .spaceExtrasDao
              .autonomyFor(workspaceId, spaceId, agentId);
          return AutonomyLevel.tryFromWire(stored?.autonomyLevel) ??
              AutonomyLevel.actWithApproval;
        },
    resolveRemainingBudgetMicros:
        ({required String workspaceId, required String agentId}) async {
          final policy = await DaoBudgetPolicyRepository(
            workspaceDbs,
          ).getPolicyForScope(workspaceId, 'agent', agentId);
          if (policy == null || policy.isUnlimited || !policy.hardStopEnabled) {
            return null;
          }
          return policy.monthlyBudgetMicros - policy.spentMicros;
        },
  );
  final messagingRepository = DaoMessagingRepository(workspaceDbs);
  final conversationRepository = DaoConversationRepository(workspaceDbs);

  // ONE instance, shared by the three halves that have to meet: the harness
  // `ask_user` tool, the MCP `ask_user` tool (Claude and Pi block inside the
  // tool call), and the RPC catalog (where `messaging.updateMessage` carries
  // the client's answer back and completes it). Two instances would mean the
  // agent waits on a completer nobody can reach — which is the state this
  // subsystem was in.
  //
  // The timeout is generous but finite: a question nobody answers must end as
  // a tool error the agent can act on, not as a run pinned forever.
  //
  // Each question also tells the operator an agent is waiting on them, and
  // marks that notification resolved once it closes (the publisher is built
  // below, once the agent roster exists to name the asker).
  late final AgentAwaitingInputPublisher agentAwaitingInput;
  final agentQuestions = AgentQuestionService(
    messagingRepository,
    conversations: conversationRepository,
    timeout: kAgentQuestionTimeout,
    expireQuestion: (workspaceId, messageId) =>
        workspaceDbs.of(workspaceId).messagingDao.expireQuestion(messageId),
    onAsked: (request, messageId) =>
        agentAwaitingInput.questionAsked(request, messageId),
    onClosed: (messageId) => agentAwaitingInput.questionClosed(messageId),
  );

  // Content-addressed storage for the screenshots `browser_use` /
  // `computer_use` / `mobile_use` return. Lives under the WORKSPACE's own
  // directory (beside its database) so it is deleted with the workspace and
  // cannot be read across the isolation boundary — the same rule the database
  // split enforces structurally. The layout comes from `workspaceDirPath` so
  // there is one definition of where a workspace's files live.
  final fileCatalog = DaoFileCatalogRepository(workspaceDbs);
  final blobStore = BlobStore(
    workspaceDir: (workspaceId) =>
        workspaceDirPath(config.dataDir, workspaceId),
    onArtifactStored: (workspaceId, stored, creatorId) async {
      await fileCatalog.recordArtifact(
        workspaceId: workspaceId,
        name: 'screenshot',
        path: stored.ref,
        mediaType: stored.mediaType,
        bytes: stored.bytes,
        creatorId: creatorId,
      );
    },
    isProtectedHash: (workspaceId, hash) =>
        fileCatalog.hasPath(workspaceId, 'blob:sha256:$hash'),
  );
  // The conversation's real history, so the next run continues it instead of
  // reading a `<context>` summary of it — and so a `checkpoint` label survives
  // a restart, which is the only way `rewind` means anything across one. Beside
  // the workspace's own database and blobs, so deleting the workspace deletes
  // its transcripts with everything else.
  final transcriptStore = FileHarnessTranscriptStore(
    workspaceDir: (workspaceId) =>
        workspaceDirPath(config.dataDir, workspaceId),
  );
  final toolOutputStore = FileToolOutputStore(
    workspaceDir: (workspaceId) =>
        workspaceDirPath(config.dataDir, workspaceId),
  );
  final claudeSessionStore = FileClaudeNativeSessionStore(
    workspaceDir: (workspaceId) =>
        workspaceDirPath(config.dataDir, workspaceId),
  );

  // ONE pool for the whole host, shared across runs: a language server's cost
  // is its indexing pass, so a per-run supervisor would re-index every project
  // on every dispatch. Servers start LAZILY — on the first request that needs
  // one, which is almost always the first edit to a file it claims — so a host
  // that never touches Dart never starts an analyzer. Idle ones are swept.
  final lspSupervisor = LspSupervisor();

  // Bound below, where the rig service is constructed. Late rather than
  // moved: the enclosure stack needs half the runtime's wiring, while the
  // dispatch adapter is assembled before it — and the only reader is a closure
  // that runs when a model runs a cell, long after boot.
  RigService? enclosureService;

  // Bounded like a rig, and for the same reason: an adapter owns a STOPPED
  // process holding whatever that process holds (a port, a lock, a database
  // connection), so it gets a hard TTL and is torn down on shutdown. An
  // orphaned adapter outlives the server and answers to nobody.
  final debugSupervisor = DebugSessionSupervisor();

  // Built here rather than at the indexer's use site so a missing grammar is
  // caught at boot instead of on the first index run, and so the structural
  // tools (which are wired into the dispatch adapter a few hundred lines
  // below) can share the same resolver rather than growing a second one.
  final grammarManager = GrammarManager(
    httpClient: createHttpClient(),
    grammarsDir: paths.grammarsRoot,
    onLog: (tag, message, [error, stackTrace]) =>
        CcHostLog.warning('grammar[$tag]: $message'),
  );
  // One tree-sitter parser for the whole host, shared by `ast_grep` /
  // `ast_edit`. Warmed after the ready banner rather than here: resolving
  // grammars touches the filesystem, and the desktop parses that banner under
  // a hard 20s timeout and KILLS the child on expiry.
  final astParsers = AstParserProvider(resolve: grammarManager.resolve);

  // The headless server owns the FULL newsfeed surface (DB reads + RSS
  // fetch/refresh/feed-management) via the same repository the desktop uses,
  // composing the cc_infra RSS fetcher with the cc_persistence RSS DAO.
  // One policy for every newsfeed fetch: member- and publisher-chosen URLs
  // never reach a non-public address (SECURITY.md, network boundaries).
  final newsfeedAddressPolicy = NewsfeedAddressPolicy.system();
  final newsfeedRepository = DaoNewsfeedRepository(
    globalDb.rssDao,
    RssFetcherService(
      createHttpClient(),
      addressPolicy: newsfeedAddressPolicy,
    ),
    // Feeds without a space image fall back to the site HTML's
    // <link rel="icon"> (e.g. lea.verou.me).
    siteIcons: SiteIconResolver(
      createHttpClient(),
      addressPolicy: newsfeedAddressPolicy,
    ),
  );

  final agentRepository = DaoAgentRepository(workspaceDbs);
  agentAwaitingInput = AgentAwaitingInputPublisher(
    eventBus: eventBus,
    agents: agentRepository,
  );
  final agentRunLogRepository = DaoAgentRunLogRepository(workspaceDbs);
  final llmCallRecordRepository = DaoLlmCallRecordRepository(workspaceDbs);
  // Per-run activity timelines (subagent runs above all). Kept in its own table
  // so the run-log list watches never ship the fat segment payload.
  final runTranscriptRepository = DaoRunTranscriptRepository(workspaceDbs);
  final repoRepository = DaoRepoRepository(workspaceDbs);
  final conversationReadRepository = DaoConversationReadRepository(
    workspaceDbs,
  );
  final memoryDomainRepository = DaoMemoryDomainRepository(workspaceDbs);
  final memoryAccessGrantRepository = DaoMemoryAccessGrantRepository(
    workspaceDbs,
  );
  final agentWorkingMemoryRepository = DaoAgentWorkingMemoryRepository(
    workspaceDbs,
  );
  // PRD 04 memory-intelligence repos (conflict, semantic graph, hot tier,
  // harmonized beliefs).
  final memoryConflictRepository = DaoMemoryConflictRepository(workspaceDbs);
  final episodicEdgeRepository = DaoEpisodicEdgeRepository(workspaceDbs);
  final workingMemoryItemRepository = DaoWorkingMemoryItemRepository(
    workspaceDbs,
  );
  final memoryFactRepository = DaoMemoryFactRepository(
    workspaceDbs,
    // Facts are embedded on write and searched semantically once the embedding
    // model is installed; until then `SearchMemoryTool` degrades to keyword.
    embeddingService: embeddingService,
  );
  final memoryPolicyRepository = DaoMemoryPolicyRepository(workspaceDbs);
  final providerPolicyRepository = DaoProviderPolicyRepository(workspaceDbs);

  final resolveDomainUseCase = ResolveOrCreateDomainUseCase(
    domainRepository: memoryDomainRepository,
    grantRepository: memoryAccessGrantRepository,
  );
  // Shared deterministic writer (propose_fact + harvest + consolidation), wired
  // with conflict detection + episodic linking + memory-stream events.
  final recordMemoryFactUseCase = RecordMemoryFactUseCase(
    factRepository: memoryFactRepository,
    resolveDomainUseCase: resolveDomainUseCase,
    conflictRepository: memoryConflictRepository,
    edgeRepository: episodicEdgeRepository,
  );
  // Passive heuristic extraction → durable facts (no host LLM port today).
  final extractMemoryUseCase = ExtractMemoryUseCase(
    extractor: const MemoryExtractor(),
    recordFact: recordMemoryFactUseCase,
  );
  // Two-tier working→episodic consolidation `sleep()` job.
  final memoryConsolidationService = MemoryConsolidationService(
    workingMemory: workingMemoryItemRepository,
    recordFact: recordMemoryFactUseCase,
  );
  // Cross-agent SHMR memory harmonization.
  final harmonizeMemoryUseCase = HarmonizeMemoryUseCase(
    factRepository: memoryFactRepository,
    conflictRepository: memoryConflictRepository,
  );
  final promoteFactsUseCase = PromoteFactsToPolicyUseCase(
    policyRepository: memoryPolicyRepository,
    grantRepository: memoryAccessGrantRepository,
    accessPolicy: const MemoryAccessPolicy(),
  );
  final supersedeFactUseCase = SupersedeFactUseCase(
    factRepository: memoryFactRepository,
  );
  final supersedePolicyUseCase = SupersedePolicyUseCase(
    policyRepository: memoryPolicyRepository,
  );
  final reviewSpaceRepository = DaoReviewSpaceRepository(workspaceDbs);
  final isolatedRepoRepository = DaoIsolatedRepoRepository(workspaceDbs);
  final spaceStackRepository = DaoSpaceStackRepository(workspaceDbs);
  final voiceProfileRepository = DaoVoiceProfileRepository(workspaceDbs);
  final meetingRepository = DaoMeetingRepository(workspaceDbs);
  final ticketLinkRepository = DaoTicketLinkRepository(workspaceDbs);
  final pipelineRunRepository = PipelineRunRepositoryImpl(
    workspaceDbs,
    globalDb.workspaceRouteDao,
  );
  // Usage-analytics switch + the server's own reporting, before any publish.
  final telemetry = startServerTelemetry(
    settings: serverSettingsRepository,
    eventBus: eventBus,
    runLogs: agentRunLogRepository,
    pipelineRuns: pipelineRunRepository,
    environment: serverEnv,
    isDemo: demoBuilder != null,
  );
  // Filled once the pipeline body registry is assembled below; pipeline saves
  // then refuse a step body this host never registered.
  final pipelineBodyKeys = <String>{};
  final pipelineRepository = PipelineRepositoryImpl(
    workspaceDbs,
    knownBodyKeys: () => pipelineBodyKeys,
  );
  final pipelineTriggerRepository = PipelineTriggerRepositoryImpl(
    workspaceDbs,
    globalDb.workspaceRouteDao,
    webhookSecrets,
  );
  final teamRepository = TeamRepositoryImpl(workspaceDbs);
  final orchestrationRepository = DaoOrchestrationRepository(workspaceDbs);
  final workspaceRepository = DaoWorkspaceRepository(
    globalDb.workspaceRegistryDao,
    workspaceDbs,
  );
  _wireWorkspaceConnect(
    connectSettings: connectSettings,
    connectClient: connectClient,
    workspaceRepository: workspaceRepository,
    workspaceGitHub: workspaceGitHub,
  );
  // `owner/name` → workspace ids, for the notification poller's per-repo
  // lookup (see [RepoWorkspaceIndex] for why it is an index and not a scan).
  final repoWorkspaceIndex = RepoWorkspaceIndex(workspaceRepository);
  // Calendar (workspace-scoped reads via the workspace clause). Only the READ
  // surface is exposed over RPC; the write path (account connect/disconnect,
  // RSVP, the sync reconciler, the alert sweep, meeting linking) depends on the
  // host-resident OAuth tokens + Google API client, so it is never reached here.
  final calendarRepository = DaoCalendarRepository(workspaceDbs);
  final (:serverCalendar, :linearClients, :klipyGifs) = _wireProviderAppLanes(
    calendarRepository: calendarRepository,
    workspaceRepository: workspaceRepository,
    eventBus: eventBus,
    secrets: secrets,
    providerSignIn: providerSignIn,
    providerApps: providerApps,
    workspaceApps: workspaceProviderApps,
    userCredentials: userCredentials,
    connectClient: connectClient,
    klipyAppKey: config.klipyAppKey,
  );

  // Live weather (Open-Meteo, keyless) + the server-side generative soundscape
  // engine. The hub reads the workspace's location/conditions from the weather
  // service, folds in the daypart and streams generated MP3 audio to thin
  // clients over the `/soundscape/*` HTTP routes. No network degrades to a
  // default context. The MP3 encoder dylib does NOT degrade — it is boot-required
  // (the preflight above), so `streamFor` throws on a broken install instead of
  // 404ing a feature the host is supposed to have; the routes still 404 for the
  // behavioural cases (hub disposed, session cap reached).
  final weatherService = ServerWeatherService(
    client: WeatherApiClient(),
    dataDir: config.dataDir,
  );
  // The selectable font catalogue (`fonts.list` + `/proxy/font`). The host owns
  // this because clients cannot: font upstreams pick their format from the
  // request's `User-Agent`, serving browsers `woff2`, which Skia cannot decode —
  // and a browser `fetch()` cannot override that header. Offline or upstream-
  // down leaves an empty catalogue and the picker keeps its bundled + system
  // fonts.
  final fontCatalog = FontsourceCatalogService(
    cacheFilePath: p.join(config.dataDir, 'font_catalog.json'),
  );
  // Community ABP filter lists for the newsfeed content blocker. Cached under
  // the data dir — never fetched by a thin client. Boot does not await a
  // network fill; autoUpdate runs after the ready banner. The demo does not
  // dial EasyList (`allowNetwork: false`).
  final filterLists = FilterListService(
    cacheDir: p.join(config.dataDir, 'filter_lists'),
    allowNetwork: demoBuilder == null,
  );
  unawaited(filterLists.autoUpdate());
  final soundscapeHub = SoundscapeHub(
    weather: weatherService,
    // Resolve the libmp3lame dylib from the same app-support root the other
    // natives use (dev), falling back to the release bundle — otherwise the
    // encoder is never found in dev and audio silently 404s.
    encoderLibraryPaths: CcPaths(config.dataDir).lameFfiDylibCandidatePaths(),
  );

  // The one record of which linked repos the server cannot act on (see
  // RepoAccessRegistry): written by the poller, the link sweep, automation
  // mints and link verification; read by the automation gate and the wire.
  final repoAccess = RepoAccessRegistry(
    cacheFor: (workspaceId) => workspaceDbs.cacheOf(workspaceId).cacheDao,
  );
  // A linked repository is pinned by the forge's durable id: every mint and
  // every GitLab/Bitbucket request for it first confirms its path still
  // names that repository (see ForgeRepoPins).
  final forgeRepoPins = ForgeRepoPins(
    repos: repoRepository,
    access: repoAccess,
  );

  final (:forgeCredentials, :githubClients) = await _wireGitHubIdentity(
    userCredentials: userCredentials,
    repoAccess: repoAccess,
    forgeRepoPins: forgeRepoPins,
    workspaceRepository: workspaceRepository,
    membershipRepository: membershipRepository,
    eventBus: eventBus,
    providerSignIn: providerSignIn,
    providerApps: providerApps,
    workspaceGitHub: workspaceGitHub,
    connectSettings: connectSettings,
    connectClient: connectClient,
  );
  _wireCredentialOffboarding(
    providerSignIn: providerSignIn,
    userCredentials: userCredentials,
    membershipRepository: membershipRepository,
    workspaceRepository: workspaceRepository,
    workspaceGitHub: workspaceGitHub,
    calendarAccounts: serverCalendar.accounts,
    eventBus: eventBus,
  );
  final forgeConnections = await _bootStep(
    'resolving forge credentials',
    forgeCredentials.connections,
  );
  final connectedForges = {
    for (final c in forgeConnections)
      if (c.isUsable) c.forge,
  };
  if (connectedForges.isNotEmpty) {
    CcHostLog.info(
      'cc_server: background forge tokens — '
      '${connectedForges.map((f) => f.displayName).join(', ')}',
    );
  }

  // Background clients for automation under one repo owner in one
  // workspace: per request a one-repository token (see
  // [GitHubClients.httpForOwner]).
  RhttpClient githubHttpClientForOwner(String workspaceId, String owner) =>
      githubClients.httpForOwner(workspaceId, owner);
  GitHubApiClient githubClientForOwner(String workspaceId, String owner) =>
      githubClients.forOwner(workspaceId, owner);
  final githubAutomation = _GitHubAutomation(
    githubClients,
    workspaceRepository,
  );
  // GitLab and Bitbucket links are verified with the linking member's own
  // token; what automation meets there is the automation token's check.
  final forgeLinkChecker = ForgeLinkChecker(credentials: forgeCredentials);

  // GitLab and Bitbucket automation (no person behind it) rides ONLY the
  // repository's or workspace's automation token, a bot access token an
  // admin stored; without one that automation pauses for the repository
  // (RepoAccessRegistry `automation_token_missing`). Never a person's token.
  final forgeAutomationTokens = ForgeAutomationTokens(
    secrets: secrets,
    registry: repoAccess,
  );
  final forgeHttpClients = _ForgeHttpClients(
    credentials: forgeCredentials,
    automationTokens: forgeAutomationTokens,
    pins: forgeRepoPins,
  );
  ForgeHttpClientFactory forgeHttpClientFactoryForActor(
    String? userId, {
    String? workspaceId,
  }) => forgeHttpClients.forActor(userId, workspaceId: workspaceId);

  // GitHub as one person (their login, teams, inbox, review requests, and
  // anything they do from the UI). Keyed by the session's user, never a
  // client argument.
  GitHubApiClient githubClientForActor(String userId, {String? workspaceId}) =>
      githubClients.asPerson(userId, workspaceId: workspaceId);

  // Whether automation under [owner] in a workspace can authenticate at all,
  // decided per call so a sign-in or an app installed after boot applies
  // without a restart.
  Future<bool> hasGitHubForOwner(String workspaceId, String owner) =>
      githubClients.canReach(workspaceId, owner);
  Future<bool> hasGitHubForActor(String userId, {String? workspaceId}) =>
      githubClients.isSignedIn(userId, workspaceId: workspaceId);

  // One identity cache per (workspace, person): the cache holds a login and
  // an org → teams map, and a workspace on its own App can see a different
  // GitHub account for the same member.
  final actorGitHubIdentities = <String, ViewerGitHubIdentityCache>{};
  ViewerGitHubIdentityCache githubIdentityForActor(
    String userId, {
    required String workspaceId,
  }) => actorGitHubIdentities.putIfAbsent(
    '$userId\u0000$workspaceId',
    () => ViewerGitHubIdentityCache(
      githubClientForActor(userId, workspaceId: workspaceId).content,
    ),
  );
  // A GitHub sign-in or sign-out is a (possibly) different account: the
  // person's cached identity goes with it — in that workspace, or in every
  // workspace when their global grant changed.
  forgeCredentials.changes
      .where((change) => change.forge == ForgeHost.github)
      .listen((change) {
        final workspaceId = change.workspaceId;
        actorGitHubIdentities.removeWhere(
          (key, _) => workspaceId == null || workspaceId.isEmpty
              ? key.startsWith('${change.userId}\u0000')
              : key == '${change.userId}\u0000$workspaceId',
        );
      });

  // Who asked an agent for each pull request it opened, and the approval
  // check every server forge client runs before it approves (see
  // AgentPrRequesters): recorded server-wide in the global database by forge
  // coordinates, whichever workspace the pull request was opened through.
  final agentPrRequesters = AgentPrRequesters(
    records: DaoAgentPullRequestRequesterRepository(globalDb),
    viewer: (forge, userId, workspaceId) => forgeCredentials.viewerAccount(
      forge,
      userId: userId,
      workspaceId: workspaceId,
    ),
  );

  // One repo's forge client: its forge picks both the adapter and the
  // authenticated HTTP client ([_forgeRepoHttp]).
  ForgePrClient forgePrClientForRepo(
    Repo repo, {
    required String workspaceId,
    String? actingUserId,
    bool viaPerson = false,
  }) => forgePrClientBuilder(
    repo.forge,
    _forgeRepoHttp(
      githubClients,
      forgeHttpClients,
      repo,
      workspaceId: workspaceId,
      actingUserId: actingUserId,
      viaPerson: viaPerson,
    ),
    approvalGuard: agentPrRequesters.guardFor,
  )(repo, workspaceId: workspaceId, actingUserId: actingUserId);

  // One repo's bot/automation forge client, bounded by [actingUserId] when a
  // person triggered the post: on GitHub, a one-repository installation token
  // (`httpForRepo`, `viaPerson: false`: App bot on own Apps and listed Connect
  // installs, falling back via `connectBotOrPerson` to the person's narrowed
  // token only on unlisted Connect installs); on GitLab/Bitbucket, the
  // repository's automation token. Never a person's whole sign-in. On GitHub
  // it may approve, for a published AI review only: its guard refuses a pull
  // request an agent opened, and on Connect the review never reaches this
  // client (Connect submits it), so an approval never rides a person's
  // token.
  ForgePrClient forgeBotPrClientForRepo(
    Repo repo, {
    required String workspaceId,
    String? actingUserId,
  }) => repo.forge == ForgeHost.github
      ? forgePrClientBuilder(
          repo.forge,
          githubClients.httpForRepo(
            workspaceId,
            repo.remoteOwner,
            repo.remoteName,
            actingUserId: actingUserId,
            botApproves: true,
          ),
          approvalGuard: (repo, {required workspaceId, actingUserId}) =>
              agentPrRequesters.botGuardFor(repo),
        )(repo, workspaceId: workspaceId, actingUserId: null)
      : forgePrClientForRepo(repo, workspaceId: workspaceId);

  // Resolves the forge client for a repo coordinate in a workspace, by looking
  // the repo up and using ITS forge. This is what lets a publish land on
  // whichever forge the repo actually lives on rather than assuming GitHub.
  // Null when the coordinate names no registered repo — the caller turns that
  // into "no forge is connected for this repo" rather than a wrong-forge call.
  // [asBot] answers the bot client bounded by [actingUserId]
  // ([forgeBotPrClientForRepo]) instead of that person's own.
  Future<ForgePrClient?> forgeClientForCoord(
    String workspaceId,
    String owner,
    String repo, {
    String? actingUserId,
    bool asBot = false,
  }) async {
    final repos = await repoRepository.getAll(workspaceId);
    final matches = [
      for (final r in repos)
        if (r.remoteOwner.toLowerCase() == owner.toLowerCase() &&
            r.remoteName.toLowerCase() == repo.toLowerCase() &&
            r.hasForgeRemote)
          r,
    ];
    if (matches.isEmpty) {
      return null;
    }
    // The same owner/name on two forges is two repos; picking one would
    // publish on whichever was listed first.
    if (matches.map((r) => r.forge).toSet().length > 1) {
      throw StateError(
        '$owner/$repo names repos on more than one forge in this workspace.',
      );
    }
    return asBot
        ? forgeBotPrClientForRepo(
            matches.first,
            actingUserId: actingUserId,
            workspaceId: workspaceId,
          )
        : forgePrClientForRepo(
            matches.first,
            actingUserId: actingUserId,
            workspaceId: workspaceId,
          );
  }

  // Which linked repos each member may see PRs of: admin or read grant, AND
  // their own forge sign-in in that workspace can read it. Every workspace-wide
  // PR surface filters through it (see PrRepoVisibility); listings ride the
  // person's own credential only. The demo has no forge sign-ins: its
  // fictional repos read as reachable and only grants decide.
  final prRepoVisibility = PrRepoVisibility(
    workspaces: workspaceRepository,
    members: membershipRepository,
    access: demoBuilder != null
        ? const DemoPersonForgeAccess()
        : ServerPersonForgeAccess(
            personToken: (forge, userId, workspaceId) => forgeCredentials
                .personToken(forge, userId, workspaceId: workspaceId),
            githubPersonHttp: (userId, workspaceId) =>
                githubClients.personHttp(userId, workspaceId: workspaceId),
            personClientFor: (repo, {required workspaceId, required userId}) =>
                forgePrClientForRepo(
                  repo,
                  workspaceId: workspaceId,
                  actingUserId: userId,
                ),
            viewerLogin: (forge, userId, workspaceId) => forgeCredentials
                .viewerLogin(forge, userId: userId, workspaceId: workspaceId),
            githubTeams: (userId, workspaceId) => githubIdentityForActor(
              userId,
              workspaceId: workspaceId,
            ).teams(),
          ),
    credentialChanges: forgeCredentials.changes.map(
      (change) => (userId: change.userId, workspaceId: change.workspaceId),
    ),
    eventBus: eventBus,
  );

  final githubProfileCache = GitHubProfileCache();
  final profileCacheCredSub = forgeCredentials.changes.listen(
    (change) => githubProfileCache.invalidateUser(
      change.userId,
      workspaceId: change.workspaceId,
    ),
  );

  // PR lifecycle (workspace-scoped at the `PullRequests` table). The thin client
  // reads + writes its draft → publish → created records over RPC. Publishing
  // goes through the repo's own forge, so the same composer creates a GitHub
  // pull request, a GitLab merge request or a Bitbucket pull request without
  // the client knowing which.
  //
  // Resolved per acting user for the same reason the PR-review repositories
  // are: opening a pull request is a human's action, so it must carry their
  // name on the forge. The draft rows it reads and writes live in the workspace
  // database either way — only the outbound client differs.
  final actorPrLifecycleRepositories = <String, PrLifecycleRepository>{};
  PrLifecycleRepository prLifecycleRepositoryForActor(String? userId) =>
      actorPrLifecycleRepositories.putIfAbsent(
        userId ?? '',
        () => DaoPrLifecycleRepository(
          workspaceDbs,
          (workspaceId, owner, repo) => forgeClientForCoord(
            workspaceId,
            owner,
            repo,
            actingUserId: userId,
          ),
          eventBus: eventBus,
        ),
      );

  // Each person's commit signing key: created on request, its public half
  // added to their forge account by them, its private half used only to
  // sign their own commits (agent runs they asked for, IDE commits).
  final commitSigningKeys = CommitSigningKeys(secrets);
  // Who the commits made here name, credit and are signed by.
  final agentCommitIdentities = _wireCommitIdentities(
    githubClients: githubClients,
    githubAutomation: githubAutomation,
    forgeCredentials: forgeCredentials,
    userRepository: userRepository,
    userPreferences: userPreferencesRepository,
    workspaceSettings: workspaceSettingsRepository,
    agentRunLogs: agentRunLogRepository,
    pipelineRuns: pipelineRunRepository,
    signingKeys: commitSigningKeys,
  );
  final spaceStackService = _wireSpaceStackService(
    isolatedRepoRepository: isolatedRepoRepository,
    spaceStackRepository: spaceStackRepository,
    repoRepository: repoRepository,
    workspaceDbs: workspaceDbs,
    githubAutomation: githubAutomation,
    forgeCredentials: forgeCredentials,
    forgeAutomationTokens: forgeAutomationTokens,
    forgePrClientForRepo: forgePrClientForRepo,
    agentPrRequesters: agentPrRequesters,
    agentCommitIdentities: agentCommitIdentities,
    members: membershipRepository,
  );

  // Activity log (workspace-scoped audit trail). The headless server owns the
  // Drift `activity_log` DAO, so it serves the `activity.watchForEntity`
  // subscription (the client's entity-timeline view) over this read-only reader.
  final activityLogReader = DaoActivityLogReader(workspaceDbs);

  // The MCP agent-tool surface the server exposes via tools/list + tools/call.
  // Built before the catalog so the SHARED dispatcher backs both the RPC server
  // and the MCP HTTP server (one tool registry, two transports) and the
  // control surface the `mcp.*` catalog ops drive can be wired in.

  // Ticket relation service (blocked_by / sub-issue / duplicate links) backing
  // the typed `ticket_relation` / `list_ticket_relations`
  // tools registered post-construction below.
  final ticketLinkService = TicketLinkService(
    linkRepository: ticketLinkRepository,
    ticketRepository: ticketRepository,
  );

  // Per-conversation mode guard, built ONCE and shared: the dispatcher enforces
  // it and the discovery tools (`search_tool_bm25`, `list_my_tools`) read it to
  // report which tools are callable in the caller's conversation mode. The
  // conversation is resolved server-side (the call's own, or the agent's
  // active run), so it cannot be spoofed by omitting `conversation_id`.
  final mcpModeGuard = ModeToolGuard(
    DbModeResolver(workspaceDbs),
    runLogs: agentRunLogRepository,
  );

  // Per-conversation todo store — shared by the MCP `todo_write` tool (below)
  // and the `todos.*` RPC ops (further down). Constructed once.
  final todoRepository = DaoTodoRepository(workspaceDbs);

  // Durable per-workspace notification feed + per-user read marks. Written
  // ONLY by the recorder below (one bus subscription, one row per event —
  // never per connected device); clients watch it over `notifications.*`.
  final notificationFeedRepository = DaoNotificationFeedRepository(
    workspaceDbs,
  );
  // People's pull request reminders, in each workspace's own database. The
  // sweep below fires them; `prReminders.*` sets, reads and cancels them.
  final prReminderStore = DaoPrReminderStore(workspaceDbs);
  WebPushService? webPushService;
  final notificationFeedRecorder = NotificationFeedRecorder(
    eventBus: eventBus,
    repository: notificationFeedRepository,
    onRecorded: (item) => webPushService?.onRecorded(item),
  )..start();

  late final SandboxedAgentDispatchAdapter agentDispatch;
  final mediaRenderer = MediaRenderService(
    blobStore: blobStore,
    appSupportRoot: config.dataDir,
    resolveScope: (request) => agentDispatch.mediaReadScopeFor(request),
  );
  final workspaceFilesystem = WorkspaceFilesystemService(paths);
  // Where a linked repository's checkout may live: the workspace's own
  // storage, or anywhere on the host the server owner linked, never the data
  // dir. Everything that reaches a checkout through its path (the IDE, the
  // space provisioner, environments, enclosed terminals, the code-graph tree
  // check behind the MCP code tools, PR worktrees) reads repositories through
  // [servedRepos] / [servedWorkspaces] or admits the one it uses, so a
  // refused path is never read.
  final repoPathGuard = RepoPathGuard(
    dataDir: config.dataDir,
    workspaceDir: workspaceFilesystem.workspaceDir,
    serverOwnerUserId: ownerUserId,
  );
  final servedRepos = GuardedRepoRepository(repoRepository, repoPathGuard);
  final servedWorkspaces = ServedWorkspaceRepository(
    workspaceRepository,
    repoPathGuard,
  );
  // The code graph (MCP code tools, `codeGraph.*` ops) reads only repositories
  // that are linked and served; a refused one's index is kept, not read.
  final codeGraphRepos = servedCodeGraphRepos(
    workspaces: workspaceRepository,
    repos: repoRepository,
    guard: repoPathGuard,
  );
  // Code follows the caller's own forge access on top of the grant, admins
  // included; the server owner is exempt. Every code and space gate asks it.
  final repoForgeRead = repoForgeReadCheck(
    repos: repoRepository,
    visibility: prRepoVisibility,
    serverOwnerUserId: ownerUserId,
  );
  final rebacRepository = DaoRebacRepository(workspaceDbs);
  final rebacEngine = RebacEngine(
    repository: rebacRepository,
    membership: ServerRebacMembershipLookup(
      members: membershipRepository,
      agents: agentRepository,
      teams: teamRepository,
    ),
  );
  // The one space read gate (a read grant and forge read on every repository
  // a space exposes): the catalog, the agent MCP lane and every notification
  // path share this instance.
  final spaceRepoAccess = SpaceRepoAccess(
    dbs: workspaceDbs,
    messaging: messagingRepository,
    workspaces: workspaceRepository,
    members: membershipRepository,
    forgeRead: repoForgeRead,
    rebac: rebacEngine,
  );
  // Web push and live frames show a notification only as the feed would.
  final notificationDelivery = notificationDeliveryCheck(
    members: membershipRepository,
    workspaces: workspaceRepository,
    spaceRead: spaceRepoAccess,
    visibilityOf: (workspaceId, userId) => prRepoVisibility.resolve(
      workspaceId,
      userId,
      timeout: const Duration(seconds: 5),
    ),
  );
  // The space gate outside the catalog (the agent MCP lane, op packs): review
  // spaces by PR visibility and every space by [spaceRepoAccess], as the
  // catalog's own gate decides.
  final spaceData = PrDataGate(
    reviewSpaces: reviewSpaceRepository,
    resolve: prRepoVisibility.resolve,
    watch: prRepoVisibility.watch,
    spaceRead: spaceRepoAccess,
    rebacChanges: rebacRepository.watchChanges,
  );
  // Agents read spaces as their requester may (run gateway wired below).
  final agentSpaces = AgentSpaceVisibility(spaceData);
  // Sidebar folders, with the one-time conversion of personal folders.
  final spaceFolders = await startSpaceFolders(
    workspaceDbs: workspaceDbs,
    globalDb: globalDb,
    rebac: rebacRepository,
    engine: rebacEngine,
    messaging: messagingRepository,
    isMember: (workspaceId, userId) async =>
        await membershipRepository.getMember(workspaceId, userId) != null,
    spaceData: spaceData,
    log: CcHostLog.info,
  );
  // Code mode (`repl`): see ServerCodeMode. A public demo runs nothing on its
  // host, so code mode is unavailable there.
  final codeMode = ServerCodeMode.start(
    dataDir: config.dataDir,
    workspaceDbs: workspaceDbs,
    crossWorkspace: crossWorkspace,
    embeddings: embeddingService,
    maxProcesses: config.codeModeMaxProcesses,
    maxHeapBytes: config.codeModeMaxHeapBytes,
    demo: demoBuilder != null,
    workspaces: workspaceRepository,
    workspaceSettings: workspaceSettingsRepository,
    hiddenSpaces: agentSpaces.hiddenFor,
    events: eventBus,
  );
  final codeModeSettings = codeMode.settings;
  final documentRepository = DaoDocumentRepository(workspaceDbs);
  // Spaces and conversations as one person: the catalog's ops and the agent
  // tools call this one instance, so their gates cannot differ.
  // A member's role, read at each call an agent makes for them.
  late final WorkspaceRoleOf controlPlaneRoleOf;
  final spaceControl = SpaceControlService(
    roleOf: (workspaceId, userId) => controlPlaneRoleOf(workspaceId, userId),
    messaging: messagingRepository,
    spaceData: spaceData,
    spaceRepoAccess: spaceRepoAccess,
    rebac: rebacEngine,
    rebacRepository: rebacRepository,
    conversations: conversationRepository,
    documents: documentRepository,
    eventBus: eventBus,
    repoLessSpacesOnly: demoBuilder != null,
  );
  // A run's controls as one person. The dispatch stack is built further
  // down; it is read at each call.
  MessagingPort? runDispatch;
  final runControl = RunControlService(
    runLogs: agentRunLogRepository,
    spaceData: spaceData,
    dispatch: () => runDispatch,
    roleOf: (workspaceId, userId) => controlPlaneRoleOf(workspaceId, userId),
    conversations: conversationRepository,
  );
  final documentService = DocumentService(
    repository: documentRepository,
    rebac: rebacEngine,
    rebacRepository: rebacRepository,
    events: eventBus,
  );
  // A member removed with nobody to ask leaves no document ownerless.
  scimService.beforeMemberRemoved = (workspaceId, userId) =>
      handDocumentsToWorkspaceOwner(
        documents: documentService,
        members: membershipRepository,
        workspaceId: workspaceId,
        userId: userId,
      );
  final mcpRegistry = buildServerMcpRegistry(
    replTool: codeMode.replTool,
    documentService: documentService,
    loadDocumentPreviewImage: (workspaceId, blobRef) async {
      final hash = blobHashOf(blobRef);
      if (hash == null) {
        return null;
      }
      final bytes = await blobStore.read(workspaceId, hash);
      if (bytes == null || bytes.isEmpty) {
        return null;
      }
      return (
        base64Data: base64Encode(bytes),
        mediaType: await blobStore.mediaTypeFor(workspaceId, hash),
      );
    },
    pipelineTriggerRepository: pipelineTriggerRepository,
    hiddenSpacesForCaller: agentSpaces.hiddenFor,
    mayPostInSpace:
        ({required workspaceId, required spaceId, required userId}) async {
          try {
            await spaceControl.requirePermission(
              workspaceId,
              spaceId,
              userId,
              'post',
            );
            return true;
          } on AppException {
            return false;
          }
        },
    globalDb: globalDb,
    workspaceDbs: workspaceDbs,
    servedRepos: servedRepos,
    newsfeedRepository: newsfeedRepository,
    newsfeedOwnerUserId: ownerUserId,
    ticketRepository: ticketRepository,
    messagingRepository: messagingRepository,
    agentQuestions: agentQuestions,
    todoRepository: todoRepository,
    mediaRenderer: mediaRenderer,
    // Pipeline structured-output contract (submit_output writes outputJson).
    agentRunLogRepository: agentRunLogRepository,
    agentRunOutputs: agentRunLogRepository,
    schemaValidator: const JsonSchemaValidator(),
    // Shared with the dispatcher below so discovery tools report per-mode
    // callability with the exact rules the dispatcher enforces.
    modeGuard: mcpModeGuard,
    // Memory cluster.
    memoryFactRepository: memoryFactRepository,
    memoryPolicyRepository: memoryPolicyRepository,
    memoryDomainRepository: memoryDomainRepository,
    memoryAccessGrantRepository: memoryAccessGrantRepository,
    agentWorkingMemoryRepository: agentWorkingMemoryRepository,
    resolveDomainUseCase: resolveDomainUseCase,
    promoteFactsUseCase: promoteFactsUseCase,
    supersedeFactUseCase: supersedeFactUseCase,
    supersedePolicyUseCase: supersedePolicyUseCase,
    // PRD 04 memory intelligence (typed/decay/conflict/consolidation/SHMR).
    recordFactUseCase: recordMemoryFactUseCase,
    memoryConflictRepository: memoryConflictRepository,
    workingMemoryItemRepository: workingMemoryItemRepository,
    extractMemoryUseCase: extractMemoryUseCase,
    consolidationService: memoryConsolidationService,
    harmonizeMemoryUseCase: harmonizeMemoryUseCase,
    // On-device embedder for semantic memory + code search (degrades to keyword
    // until the embedding model is installed; guarded by `isReady`).
    embeddingService: embeddingService,
    // Code graph (nullable — nil when the code graph DAO is unavailable).
    codeGraphRepository: DaoCodeGraphRepository(
      workspaceDbs,
      embeddingService: embeddingService,
    ),
    // Verifies indexed paths against the tree the caller actually reads (the
    // conversation's isolated copy when conversation-scoped), so a drifted
    // index can't hand an agent a path that no longer exists.
    codeGraphTree: CodeGraphTreeService(
      repoRepository: servedRepos,
      workspaceRepository: servedWorkspaces,
      isolatedRepoRepository: isolatedRepoRepository,
    ),
    codeGraphRepos: codeGraphRepos,
  );
  // Human-in-the-loop approvals for privileged agent actions. Server has no
  // GUI: requests go to clients via `confirmation.watchPending` /
  // `confirmation.respond`. Same instance backs MCP, harness/dispatch and RPC
  // catalog; without it fail-closed paths deny every gated action.
  //
  // Default registry waits forever — on a headless host that parks completers
  // for process lifetime. One-hour ceiling; timeout fails CLOSED (deny),
  // matching "prompt with no approver ⇒ deny".
  // `late final`: dispatch deps close over it for the credential gate while
  // construction needs the usage cache built further down.
  late final ClaudeAccountStore claudeAccountStore;
  final pendingConfirmationRegistry = PendingConfirmationRegistry(
    timeout: const Duration(hours: 1),
  );
  final confirmationPort = RemoteConfirmationPort(pendingConfirmationRegistry);
  // The run queues: steering (a person's messages to a live run) and wakes
  // (every run the server starts on its own); see ServerRunQueues.
  final runQueues = ServerRunQueues();
  // Runs parked on a credential that cannot serve them: the approvals' bridge
  // with a longer deadline (fixing a credential means a terminal, a sign-in).
  // `--credential-gate=0` turns it off: a spent credential ends the turn. A
  // park until a usage limit's reset is also a durable wake (ServerRunQueues).
  final credentialGateRegistry = config.credentialGateSeconds <= 0
      ? null
      : PendingCredentialBlockRegistry(
          deadline: Duration(seconds: config.credentialGateSeconds),
        );
  final credentialGate = credentialGateRegistry == null
      ? null
      : runQueues.limitParkGate(credentialGateRegistry, agentRunLogRepository);
  // Every pending approval and parked run also notifies the operator, so an
  // agent waiting on them is not discovered only by opening its space.
  agentAwaitingInput.watch(
    confirmations: pendingConfirmationRegistry,
    credentialBlocks: credentialGateRegistry,
  );
  // The sandbox exec-grant prompt is asked BEFORE a run's Seatbelt profile is
  // written and HOLDS the dispatch until it resolves, so it gets its own,
  // far shorter deadline over the same registry: an hour of a parked run slot
  // is the wrong trade for a question whose fallback ("keep it blocked") is
  // both safe and the pre-existing behaviour. Resolving through the registry
  // rather than a local timer is what clears the entry, so no stale prompt is
  // left on the operator's phone.
  //
  // Only the OUT-OF-SCOPE trees reach this port: the server's own disposable
  // conversation worktrees carry implicit authority (see
  // `SandboxExecGrantService.approvedRoots`), so a routine run asks nothing
  // here — the question is what is left for the durable trees a session may
  // still name.
  final execGrantConfirmationPort = RemoteConfirmationPort(
    pendingConfirmationRegistry,
    timeout: const Duration(seconds: 90),
  );
  final sandboxExecGrantRepository = DaoSandboxExecGrantRepository(
    workspaceDbs,
  );
  final execGrantService = SandboxExecGrantService(
    repository: sandboxExecGrantRepository,
    confirmationPort: execGrantConfirmationPort,
    idFactory: () => const Uuid().v4(),
  );
  // PRD 24: the unified action-guardrail resolver + gate. Resolves an
  // agent-initiated effect against the workspace/space/agent policy store
  // (space > agent > workspace > mode preset > default) and gates it through
  // the SAME ConfirmationPort (fail-closed). Injected into the MCP dispatcher
  // below so external-CLI adapters' tool calls hit the same policy as the
  // harness; the command net + sandbox floor remain the other layers.
  final actionPolicyRepository = DaoActionPolicyRepository(workspaceDbs);
  // The tamper-evident authorization audit spine. Every guard verdict —
  // allow AND deny — is appended to the workspace's hash-chained
  // `guard_decisions` chain, carrying the attribution chain (agent → the
  // human it acts for → the rule that decided). This replaced a callback that
  // wrote one stdout line on deny and nothing else, which meant a refusal was
  // invisible to any query and an allow left no record at all.
  final guardDecisionRepository = DaoGuardDecisionRepository(workspaceDbs);
  // Optional SIEM streaming: a copy of every authorization decision shipped
  // to the operator's log pipeline. Configured in server settings (owner
  // only); absent by default. The LOCAL hash-chained copy is the source of
  // truth — this never gates a decision and never blocks a tool call.
  final auditStreamEndpoint =
      (await serverSettingsRepository.get('audit_stream_endpoint')) ?? '';
  final auditStream = auditStreamEndpoint.isEmpty
      ? null
      : (AuditStreamSink(
          endpoint: auditStreamEndpoint,
          token: await serverSettingsRepository.get('audit_stream_token'),
          onWarn: (m) => CcHostLog.warning('audit stream: $m'),
        )..start());
  // Custom (subtractive) roles, resolved per call by
  // `resolveRoleDefinition` below and edited through the `roles.*` ops.
  final workspaceRoleRepository = DaoWorkspaceRoleRepository(workspaceDbs);
  // The install-wide managed tier: an operator clamp merged MOST-RESTRICTIVE
  // with each workspace's own chain, so it can tighten what a workspace
  // decided and never loosen it. A `CC_SERVER_MANAGED_POLICY` file outranks
  // the stored rows, which is what lets an operator pin a posture no admin UI
  // can flip.
  final managedPolicy = ManagedPolicyService(
    global: globalDb,
    policyFilePath: serverEnv[ManagedPolicyService.envVar],
    onWarn: (m) => CcHostLog.warning('managed policy: $m'),
  );
  // The quiet half of the guard's audit stream: an audit records EVERY
  // verdict (allows included), so this is fed all of them and keeps only the
  // refusals no human was asked about. See the publisher — an answered
  // approval already announced and ended its own wait, and must not surface
  // again as a block.
  final agentActionBlocked = AgentActionBlockedPublisher(
    eventBus: eventBus,
    agents: agentRepository,
  );
  final actionGuard = ActionGuardService(
    repository: actionPolicyRepository,
    confirmationPort: confirmationPort,
    managedRules: managedPolicy.rules,
    // Every verdict, bounded: the audit row, the SIEM copy, the log line
    // and the blocked-action event (GuardAuditSink).
    onAudit: GuardAuditSink(
      decisions: guardDecisionRepository,
      blocked: agentActionBlocked,
      siem: auditStream?.add,
    ).record,
  );
  final mcpDispatcher = McpToolDispatcher(
    registry: mcpRegistry,
    confirmationPort: confirmationPort,
    actionGuard: actionGuard,
    // Per-conversation mode enforcement (review / plan / orchestrate tool
    // allow-lists). Without this the headless server would let an agent in
    // plan mode call mutating tools — the gate must run where the tools run.
    // Same instance the registry's discovery tools read, so "can I call this?"
    // and "you can't call this" always agree.
    modeGuard: mcpModeGuard,
    isWorkspaceReadOnly: (id) => workspaceDbs.integrityFailure(id) != null,
  );
  // A script's nested calls go through this dispatcher's own gates (mode,
  // action policy, approvals) exactly as direct calls do.
  codeMode.replTool?.bind(mcpDispatcher);

  // The headless server runs its OWN MCP surface (real desktop/web parity):
  // the `mcp.*` ops the web settings section calls resolve to this control,
  // which owns the MCP request handler over the shared dispatcher and persists
  // its config under the data dir. The handler is mounted on the main RPC
  // listener below (single port), so no separate MCP port is bound.
  final mcpControl = ServerMcpControl(
    dispatcher: mcpDispatcher,
    dataDir: config.dataDir,
  );
  // Make the advertised `tools.listChanged: true` capability real: every
  // registry mutation (external MCP servers bridged in by WorkspaceMcpServers,
  // post-boot register() calls like the skill tools below) fans
  // `notifications/tools/list_changed` out to connected SSE clients so they
  // re-list instead of serving a stale cache forever.
  mcpRegistry.onToolsChanged = mcpControl.notifyToolsChanged;
  // Scripts turning off or back on changes what the MCP endpoint lists.
  codeMode.relistOnChange(() => mcpRegistry.onToolsChanged?.call());

  // The standing approval posture for tools bridged from external MCP
  // servers (`mcp.client.approvalMode`), which re-points this dispatcher's
  // tier gate. Persisted; loaded at boot (below).
  final mcpServerSecrets = McpServerSecrets(secrets);
  final mcpClientControl = ServerMcpClientControl(
    dispatcher: mcpDispatcher,
    dataDir: config.dataDir,
  );

  // The MCP servers configured in each workspace: the workspace's own,
  // bridged into its registry layer so every run there gets them, and each
  // member's own, bridged into that member's layer so only the runs they
  // start there do (harness directly, Claude Code through this server's MCP
  // endpoint). Each audience keeps its own browser sign-ins in the secrets
  // store. A stdio server needs the current
  // server owner's approval to start; until then a remote one connects only
  // to public addresses (`pinnedPermittedConnection`, the same rule as every
  // other server-side fetch of a URL someone else chose).
  final workspaceMcpServerRepository = DaoWorkspaceMcpServerRepository(
    workspaceDbs,
  );
  final workspaceMcpServers = WorkspaceMcpServers(
    repository: workspaceMcpServerRepository,
    secrets: mcpServerSecrets,
    registry: mcpRegistry,
    serverOwnerUserId: ownerUserId,
    clientFactory: (workspaceId, userId, publishTools, tokenStore) =>
        McpClientService(
          publishTools: publishTools,
          tokenStore: tokenStore,
          publicOnlyConnection: pinnedPermittedConnection,
          log: (level, message, {Object? error}) => CcHostLog.info(
            'mcp-client[$workspaceId${userId == null ? '' : '/$userId'}]'
            '[$level]: $message',
          ),
        ),
  );
  // Gone with its workspace: connections, tools and stored values.
  workspaceGitHub.addDeletionListener(workspaceMcpServers.forgetWorkspace);
  // Which of those servers a run may call: its starter's `call` grants, or
  // for a run nobody started, the servers open to the whole workspace.
  final mcpServerRunAccess = McpServerRunAccess(
    servers: workspaceMcpServerRepository,
    rebac: rebacEngine,
    tuples: rebacRepository,
  );

  // The headless server owns a real filesystem, so it hosts the workspace
  // on-disk layout (agents / skills / conversation dirs) rooted at its data dir
  // — the same CcPaths layout the desktop uses (`paths` is constructed above
  // with the embedding model manager). A connected web/thin client resolves
  // these server-side paths + writes through them over the `fs.*` ops
  // (`workspaceFilesystem`, built above with the repository path guard).
  workspaceFilesystem.onLogoPersisted = (workspaceId, path) async {
    await fileCatalog.recordArtifact(
      workspaceId: workspaceId,
      name: p.basename(path),
      path: path,
      mediaType: switch (p.extension(path).toLowerCase()) {
        '.png' => 'image/png',
        '.jpg' || '.jpeg' => 'image/jpeg',
        '.webp' => 'image/webp',
        '.svg' => 'image/svg+xml',
        _ => 'application/octet-stream',
      },
      bytes: await File(path).length(),
    );
  };

  // Content-addressed skill bundles: register install/verify/pin tools now that
  // filesystem + GitHub exist. Fail-closed scan gate: Layers 1–2 inline (pure);
  // cache by content hash. Layer 3 (LLM) attaches below — can only tighten a
  // pass; provider outage fails open for L3 only. Injected into bundle service
  // + create_skill so nothing writes unscanned. Shared `skill_scan_results`
  // backs cache-by-hash and settings UI verdicts.
  final skillScanCache = DaoSkillScanRepository(workspaceDbs);
  final skillScanner = SkillScannerAdapter(
    scanner: const SkillScanner(),
    cache: skillScanCache,
  );
  // Skill sources: the GitHub repositories the operator registers as skill
  // catalogs (the skills.sh registry replacement). The server dials GitHub;
  // clients browse over the `skills.source*` RPC ops. All repository metadata
  // is untrusted — only the content hash CC computes over the fetched bytes is
  // trusted and every install still passes the mandatory scan gate.
  final skillSourceStore = DaoSkillSourceRepository(workspaceDbs);
  // The workspace's GitHub App reads a source (one-repository `read` tokens,
  // [GitHubClients.forSkillSource]); a person who asked falls back to their
  // own sign-in where the App cannot.
  final skillSourceGitHub = SkillSourceGitHub(githubClients);
  SkillSourcePort skillSourceCatalogFor(
    String workspaceId, {
    String? actingUserId,
  }) => skillSourceGitHub.catalog(workspaceId, actingUserId: actingUserId);
  final skillBundles = SkillBundleService(
    filesystem: workspaceFilesystem,
    scanner: skillScanner,
    scanCache: skillScanCache,
    // Publishes SkillUpdated after every gated write: the seeded
    // `skill_analysis` pipeline trigger (and any user-authored trigger)
    // re-scans the new bytes without the write path knowing about pipelines.
    eventBus: eventBus,
    // PRD 23 §2 ties PRD 24: resolve a skill's declared capabilities against
    // the workspace action policy at install, before write.
    actionGuard: actionGuard,
    // Multi-file resolve: the full directory of the named SKILL.md, pinned to
    // the latest commit touching it when the caller names no ref.
    fetchGitHubSkill:
        ({
          required String workspaceId,
          required String owner,
          required String repo,
          required String path,
          String? ref,
          String? actingUserId,
        }) => skillSourceCatalogFor(
          workspaceId,
          actingUserId: actingUserId,
        ).resolve(owner, repo, path, ref: ref),
    // PRD 23 §4 update-check: resolve latest upstream commit + default branch.
    latestCommit:
        ({
          required String workspaceId,
          required String owner,
          required String repo,
          required String path,
          String? branch,
          String? actingUserId,
        }) async => (await skillSourceGitHub.clientFor(
          workspaceId,
          owner,
          repo,
          actingUserId: actingUserId,
        )).content.getLatestCommitSha(owner, repo, path, branch: branch),
    defaultBranch:
        ({
          required String workspaceId,
          required String owner,
          required String repo,
          String? actingUserId,
        }) async => (await skillSourceGitHub.clientFor(
          workspaceId,
          owner,
          repo,
          actingUserId: actingUserId,
        )).pr.getDefaultBranch(owner, repo),
  );
  // Read-only tokens for what the workspace reads skills from without
  // linking it: its registered sources and the upstreams its lock pins (an
  // install already read them, and removing a source keeps them updating).
  githubClients.isSkillSource = (workspaceId, owner, repo) async {
    final wanted = '$owner/$repo'.toLowerCase();
    final sources = await skillSourceStore.list(workspaceId);
    if (sources.any((s) => s.fullName.toLowerCase() == wanted)) {
      return true;
    }
    final lock = await skillBundles.readLock(workspaceId);
    return lock.skills.values.any(
      (e) =>
          e.sourceType == SkillOrigin.github &&
          e.source.toLowerCase() == wanted,
    );
  };
  // PRD 23 §6 enforcement: quarantined skills are refused agent links. The
  // filter is attached here (not in the constructor) because its verdict source
  // is `skillBundles` itself, which is built over `workspaceFilesystem`.
  //
  // The filter answers "may this skill be linked?" ([SkillQuarantineGuard.mayLink]).
  // [SkillQuarantineGuard.isQuarantined] answers the opposite question; wiring
  // that one strips every healthy attachment and leaves the prompt with the
  // skill names alone.
  final skillQuarantineGuard = SkillQuarantineGuard(
    agents: agentRepository,
    bundles: skillBundles,
    filesystem: workspaceFilesystem,
  );
  workspaceFilesystem.linkFilter = skillQuarantineGuard.mayLink;
  // The skills antivirus as a pipeline (PRD 23 §2/§6): the analysis service is
  // the workhorse both the pipeline body (engine runs) and the settings UI's
  // synchronous scan ops (projection runs recorded by the reporter) drive.
  // The pipeline's isEnabled switch governs recording — disabled means no run
  // rows, never no scanning.
  final skillAnalysisReporter = SkillAnalysisRunReporter(
    pipelineRunRepository,
    pipelineRepository,
    onError: (message) => CcHostLog.warning('skill analysis: $message'),
  );
  final skillAnalysis = SkillAnalysisService(
    bundles: skillBundles,
    quarantineGuard: skillQuarantineGuard,
    reporter: skillAnalysisReporter,
    pipelines: pipelineRepository,
    runs: pipelineRunRepository,
  );
  mcpRegistry
    ..register(InstallSkillTool(bundles: skillBundles))
    ..register(VerifySkillsTool(bundles: skillBundles))
    ..register(PinSkillTool(bundles: skillBundles))
    // PRD 23 §4 update flow: check for upstream updates (read) + apply one
    // through the FULL scan gate (approval-gated, re-pins with rollback hash).
    ..register(ListSkillUpdatesTool(bundles: skillBundles))
    ..register(UpdateSkillTool(bundles: skillBundles))
    // Previously defined but unregistered — wired now behind the same scan gate
    // (create_skill runs the lighter Layers 1-2 gate on save; list_skills is a
    // read).
    ..register(
      CreateSkillTool(filesystem: workspaceFilesystem, scanner: skillScanner),
    )
    ..register(ListSkillsTool(filesystem: workspaceFilesystem));

  // One shared change-signal bus: the pollers below (and PR mutations) publish
  // into it and every open `pr_review.watch*` stream re-validates on a signal
  // — that is what pushes GitHub-side changes to connected clients without a
  // refresh button. Webhooks are deliberately not the transport here: this
  // server may run with no public URL/tunnel at all, so polling with
  // conditional requests is the universal baseline.
  final prChangeSignals = PrChangeSignals();

  // Poller fans out per forge into one snapshot; a down/unauth forge is
  // isolated to its own repos. Every supported forge gets a delegate so
  // membership does not freeze at boot.
  // The GitHub adapter resolves a client per (workspace, repo owner): each
  // request carries that workspace's one-repository token.
  final openPrFetchAdapter = MultiForgeOpenPrFetchAdapter({
    for (final forge in ForgeHost.supported)
      forge: forge == ForgeHost.github
          ? GitHubOpenPrFetchAdapter(
              // One-repository clients: each sweep request carries a token
              // for exactly the repo it reads.
              githubClients.forRepo,
              isOwnerSuspended: (workspaceId, owner) async =>
                  (await githubClients.botPresence(
                    workspaceId,
                  ))?.suspendedOwners.contains(owner.toLowerCase()) ??
                  false,
            )
          : ForgeClientOpenPrFetchAdapter(forgePrClientForRepo),
  });
  final openPrPoller = OpenPrPollingService(
    fetchPort: openPrFetchAdapter,
    workspaceRepository: workspaceRepository,
    workspaceDbs: workspaceDbs,
    changeSignals: prChangeSignals,
    prToWire: pullRequestToWire,
    eventBus: eventBus,
    // Every open-PR list the sweep reads settles the agent PR rows still
    // pending by head branch (an open that timed out or 5xx'd).
    onOpenPrsRead: (_, repo, openPrs, {required complete}) =>
        agentPrRequesters.reconcile(repo, openPrs, complete: complete),
    // The author gate for the merge-readiness / review-decision / checks
    // lanes. This poller sweeps EVERY open PR in every linked repo, so without
    // a viewer login it would announce strangers' work. Each event goes to
    // the member who authored the PR, matched by that member's own login on
    // the PR's forge; a member who has not connected it answers empty.
    memberLoginsFor: (workspaceId, forge) async {
      final logins = <String, String>{};
      for (final member in await membershipRepository.getForWorkspace(
        workspaceId,
      )) {
        try {
          logins[member.userId] = await forgeCredentials.viewerLogin(
            forge,
            userId: member.userId,
            workspaceId: workspaceId,
          );
        } on Object catch (e) {
          CcHostLog.warning(
            'open_pr_poll: ${forge.displayName} login for ${member.userId} '
            'unavailable: $e',
          );
        }
      }
      return logins;
    },
    // Every GitHub client the sweep uses reports its x-ratelimit headers
    // here; a workspace under 15% of its quota pauses until the reset.
    rateBudget: githubClients.rateBudget,
    // A repo the sweep cannot read is parked here, the one record every
    // surface (the repo-access stream, automation mints) reads.
    repoAccess: repoAccess,
    classifyAccess: _classifyRepoAccess(
      forgeAutomationTokens: forgeAutomationTokens,
      githubClients: githubClients,
    ),
  );

  // Assembled at ONE point, which is possible because everything it needs
  // (databases, the registry, identity, the event bus, blobs, the poller) is
  // already built above. Below, ~14 substitution sites read `demo?.x ?? realX`
  // or `demo == null ? realX : null`; there are no `if (demo)` branches, so the
  // demo's whole policy stays one object a test can enumerate.
  // Filled in below, where `WorkspaceSeeder` is actually constructed (~5.4k
  // lines further down). The demo's pool only calls it from `start()`, which
  // runs after the ready banner, so the late binding is never observed unset —
  // the same shape as `networkRuntimeHolder`.
  WorkspaceSeeder? demoBaseSeeder;
  final bootWork = _BootWork();
  final afterReady = _AfterReady();
  DemoMeetingService? demoMeeting;
  DemoReviewService? demoReview;
  // Assigned once the dispatch service exists: a reaped visitor's replays
  // stop before their workspace's database goes.
  Future<void> Function(String workspaceId)? stopDemoRuns;
  final demoLimits = demoBuilder == null
      ? null
      : DemoLimits.fromEnvironment(serverEnv);
  final demo = demoBuilder == null
      ? null
      : await demoBuilder(
          DemoRuntimeContext(
            limits: demoLimits!,
            dataDir: config.dataDir,
            publicUrl: config.publicUrl,
            signalingUrl: config.signalingUrl,
            globalDb: globalDb,
            workspaceDbs: workspaceDbs,
            workspaceRepository: workspaceRepository,
            userRepository: userRepository,
            membershipRepository: membershipRepository,
            secrets: secrets,
            eventBus: eventBus,
            changeSignals: prChangeSignals,
            pullRequestToWire: pullRequestToWire,
            describeDescriptor: () async =>
                (await descriptorService.describe()).toJson(),
            relayRoom: () => serverIdentity.relayRoom,
            onVisitorReap: (workspaceId) async {
              await demoMeeting?.retireWorkspace(workspaceId);
              await demoReview?.retireWorkspace(workspaceId);
              await stopDemoRuns?.call(workspaceId);
            },
            // The product's own seeder, so a demo workspace starts as a
            // NORMAL workspace (CEO, specialists, the built-in pipelines)
            // that the demo then furnishes and prunes.
            baseSeed: (workspaceId) async => demoBaseSeeder?.seed(workspaceId),
            // The inbox's "agent is waiting on you" lane reads the LIVE
            // confirmation registry; the demo seeder furnishes it with one
            // pending approval per workspace. No timeout: it stays pending
            // until a visitor resolves it through `confirmation.respond`.
            registerConfirmation: (request) => pendingConfirmationRegistry
                .register(request, timeoutOverride: null)
                .approved,
            // Real newsfeed articles within seconds of a claim, not on the
            // next 30-minute sweep. Best-effort inside; failures are logged
            // there, never surfaced to the visitor.
            refreshNewsfeed: (userId) => newsfeedRepository
                .refreshAll(userId)
                .timeout(const Duration(seconds: 20))
                .then(
                  (_) {},
                  onError: (Object e) {
                    CcHostLog.warning(
                      'demo: newsfeed refresh for $userId failed: $e',
                    );
                  },
                ),
            log: (message) => _announce('cc_server: $message'),
          ),
        );
  // Claude Code's models and the window each runs with, read live from the
  // installed CLI as the account unattributed dispatches use sees it, so a new
  // model needs no app update. A demo never spawns the CLI: it offers the
  // family aliases only. `claudeAccountStore` is read lazily — it is built
  // further down, before anything can ask.
  final claudeCodeModels = ClaudeCodeModelCatalog(
    resolveBinary: demo != null ? (_) async => null : null,
    configDir: () async {
      final accounts = await claudeAccountStore.list();
      final account =
          accounts.where((a) => a.isDefault).firstOrNull ??
          accounts.firstOrNull;
      return account == null
          ? null
          : claudeAccountStore.configDirFor(account.id);
    },
  );
  demoMeeting = demo != null ? DemoMeetingService(meetingRepository) : null;
  if (demo != null) {
    _announce(
      'cc_server: DEMO MODE — ${demo.profile.runtimeType} lockdown, '
      'fictional provider accounts, no execution surface',
    );
  }
  // Background push is an explicitly enabled, per-device capability. Never
  // mount it in the public demo or let a browser choose its recipient identity.
  if (demo == null) {
    final pushRepository = WebPushRepository(secrets);
    final storedVapid = await pushRepository.readVapid();
    late final VapidIdentity vapid;
    if (storedVapid == null) {
      final generated = await VapidIdentity.generate();
      await pushRepository.writeVapid(generated.persisted);
      vapid = generated.identity;
    } else {
      vapid = await VapidIdentity.restore(storedVapid);
    }
    webPushService = WebPushService(
      repository: pushRepository,
      devices: globalDb.pairedDeviceDao,
      workspaceExists: (id) async =>
          await globalDb.workspaceRegistryDao.getById(id) != null,
      isMember: (workspaceId, userId) async =>
          await membershipRepository.getMember(workspaceId, userId) != null,
      canViewNotification: notificationDelivery,
      ownerUserId: ownerUserId,
      viewerLogin: (userId, workspaceId) => forgeCredentials.viewerLogin(
        ForgeHost.github,
        userId: userId,
        workspaceId: workspaceId,
      ),
      vapid: vapid,
    );
  }

  // The CALLER's merged history, asked of each forge under that caller's own
  // per-forge identity — the same human is `octocat` on GitHub and something
  // else on GitLab, so there is no single login to search by, and the server's
  // viewer identity is not the member's. Both tear-offs already take the
  // acting user, so the per-actor threading is the op handler's one argument.
  //
  // GitHub and GitLab are asked with ONE search each under the person's own
  // sign-in (GitHub in chunks of repos; GitLab across every project, then
  // filtered to the linked ones). Bitbucket has no such search: it is asked
  // repo by repo.
  final mergedHistory = MultiForgeMergedHistory(
    clientFor: forgePrClientForRepo,
    viewerLoginFor: forgeCredentials.viewerLogin,
    githubSearch: _githubMergedSearch(githubClients),
    gitlabSearch: _gitlabMergedSearch(forgeHttpClientFactoryForActor),
  );

  // Authenticated PR-review host, one factory per connected forge. Lights up
  // the `pr_review.*` detail/diff/comment ops over RPC for every repo whose
  // forge has a credential; repos on an unconnected forge resolve to the empty
  // repository and their surface reads "connect <forge>" rather than failing.
  //
  // The local-git diff source backs the >3000-file fallback and the
  // >20 000-line raw-diff fallback, and runs `git` on the server's own
  // checkout. A null rift client means "no CoW seeding wired here, use a
  // network clone" — distinct from a rift client whose dylib will not load,
  // which is a broken install and throws (see `PrCloneManager._tryRiftCopy`).
  final localGitPrDiffSource = LocalGitPrDiffSource(
    git: const ProcessGitCommandAdapter(),
    filesystem: workspaceFilesystem,
    githubTokenFor: (workspaceId, owner, repo) => githubAutomation.repoToken(
      workspaceId,
      owner,
      repo,
      GitHubTokenScope.read,
    ),
  );
  // One registry per acting user. Every `pr_review.*` mutation — approve,
  // comment, reply, react, merge, assign, request reviewers — goes out on the
  // client this registry built, so the registry is where "as whom" is decided.
  // A single shared registry (what this was) authored all of them as the
  // server's app identity, whoever clicked.
  //
  // Memoized per user rather than per call: each registry holds three HTTP
  // clients whose interceptors read the credential per request, so this caches
  // plumbing and never a token.
  final actorForgeRegistries = <String, ForgeProviderRegistry>{};
  ForgeProviderRegistry forgeRegistryForActor(
    String? userId, {
    String? workspaceId,
  }) => actorForgeRegistries.putIfAbsent(
    '${userId ?? ''}\u0000${workspaceId ?? ''}',
    () =>
        // A demo's PR surface is cache-backed and holds no client at all,
        // so there is nothing to author writes as and nothing to dial.
        demo?.forgeRegistryFor(userId) ??
        buildForgeProviderRegistry(
          workspaceDbs: workspaceDbs,
          httpClientFactory: forgeHttpClientFactoryForActor(
            userId,
            workspaceId: workspaceId,
          ),
          // A person reads GitHub as themselves; with no person the
          // factory's GitHub client sends no credential.
          githubHttp: userId == null || userId.isEmpty
              ? forgeHttpClientFactoryForActor(
                  null,
                  workspaceId: workspaceId,
                ).of(ForgeHost.github)
              : githubClients.personHttp(userId, workspaceId: workspaceId),
          localGitSource: localGitPrDiffSource,
          approvalGuard: agentPrRequesters.guardFor,
          eventBus: eventBus,
          changeSignals: prChangeSignals,
          blobStore: blobStore,
        ),
  );

  _bootMark('wiring agent executor + tool surface');
  // The headless server runs agents itself now that the dispatch engine is
  // Flutter-free: `claude -p` (and the other CLIs) are spawned through the
  // sandboxed dispatch session and AgentStreamProcessor persists streamed
  // segments onto the message rows connected clients already watch
  // (`messaging.watchMessages`) — so a web/thin client's "send + dispatch"
  // reply streams in with no extra infra. Credentials come from the server's
  // environment (no OS keychain).
  // Every sandboxed process (a dispatch's CLI, the harness shell, a space
  // terminal, a pipeline shell step) is wrapped by this manager, which keeps
  // the data dir and the `.env` out of it but for what the run is handed.
  final sandboxManager = SandboxManager(
    hiddenPaths: [
      config.dataDir,
      if (locateDotenvDirectory() case final envDir?)
        '${envDir.path}${Platform.pathSeparator}.env',
    ],
    // No sandbox may replace the code mode runner the host runs unconfined.
    extraHostExecutableDirs: codeMode.hostExecutableDirs,
  );
  final nativeSandbox = NativeSandboxAdapter(manager: sandboxManager);
  // Sandbox DETECTION reports this host's real OS-native capabilities (which
  // backends are available + the recommended one) so a connected web/thin
  // client's Settings → Sandboxing page reflects the SERVER host, not the
  // browser.
  final sandboxDetector = SandboxBackendDetector([
    NoSandboxAdapter(),
    nativeSandbox,
  ]);
  // Execution follows sandbox detection. `SandboxManager.wrap` throws on hosts
  // with no backend (Windows); `LinuxSandbox` needs `bwrap` + `socat`. Probe is
  // cheap (const on macOS, two PATH lookups on Linux).
  //
  // Both seams required — transports do not share one:
  //   * `sandbox` (SandboxPort): claudeCli via launch/exec
  //   * `sandboxManager`: ACP (Cursor) + harness `bash` via `wrap()`
  // Each path sets `SandboxSpec.protectedPaths` itself; deny-write over
  // registered checkouts applies only once a backend is attached here.
  final sandboxProbe = await nativeSandbox.probe();
  final hostExecutionPosture = HostExecutionPosture.resolve(
    sandboxEnabled: config.sandboxEnabled,
    backendAvailable: sandboxProbe.available,
  );
  final useNativeSandbox = hostExecutionPosture.confined;
  if (useNativeSandbox) {
    CcHostLog.info('cc_server: agent sandbox ON — ${sandboxProbe.note}');
  } else if (!config.sandboxEnabled) {
    CcHostLog.warning(
      'cc_server: agent sandbox DISABLED by --sandbox off. Agent runs are '
      'bounded by env sanitization, the command policy and the action '
      'guardrails only.',
    );
  } else {
    CcHostLog.warning(
      'cc_server: no OS-native agent sandbox on this host '
      '(${sandboxProbe.note ?? Platform.operatingSystem})'
      '${sandboxProbe.installHint == null ? '' : ' — ${sandboxProbe.installHint}'}. '
      'Only agent runs the server owner is accountable for start, unconfined; '
      'everyone else is refused until the backend is installed or the sandbox '
      'is turned off.',
    );
  }
  // Every GitHub token a sandbox, rig or the agent run gateway receives is
  // for exactly one repository, bounded by the accountable human, from the
  // workspace's App, the server's own App, or Connect. No fallback.
  final CredentialBrokerPort credentialBroker = GitHubScopedCredentialBroker(
    githubClients,
  );
  // The action policy's reach into an agent's sandbox. Agents hold no forge
  // token: their git fetches the repositories they work on through here, on
  // GitHub, GitLab and Bitbucket, on a credential the gateway keeps; their
  // `gh` asks here for a read-only GitHub one; and their git config routes
  // every GitHub push here, where the "Push to a remote" rule is asked before
  // the push is forwarded on a write token the gateway keeps. Claude Code's
  // `Bash` calls are asked about through its PreToolUse hook on the same
  // endpoint. Mounted on the MCP surface, so it rides the loopback port
  // agents already dial.
  final lateEnvironments = LateEnvironmentPort();
  final agentRunGateway = AgentRunGateway(
    guard: actionGuard,
    broker: credentialBroker,
    loopbackBase: mcpControl.agentLoopbackBase,
    // A run pushes only to a GitHub repo linked to its workspace that the
    // person who asked for it holds Control Center's write grant on.
    repoAllowed: agentPushRepoCheck(
      linkedRepos: (workspaceId) =>
          workspaceRepository.watchReposForWorkspace(workspaceId).first,
      members: membershipRepository,
    ),
    // A run fetches its GitLab and Bitbucket repositories on the token of the
    // person who asked for it, or, when nobody did, on the repository's
    // automation token; never one for the other (as `stack_publish` does).
    fetchCredential: agentFetchCredential(
      linkedRepos: (workspaceId) =>
          workspaceRepository.watchReposForWorkspace(workspaceId).first,
      personToken: (forge, userId, workspaceId) =>
          forgeCredentials.personToken(forge, userId, workspaceId: workspaceId),
      automationToken: forgeAutomationTokens.tokenForRepo,
    ),
    // Signs a requested run's commits with the requester's own signing key.
    // The demo signs nothing.
    signing: demo != null ? null : commitSigningKeys,
    // A commit a push stands on but does not carry must already be
    // published in the repository; GitHub's compare answers that.
    ancestry: githubPushAncestry(GitHubRest()),
  );
  mcpControl
    ..agentRoutes = agentRunGateway.handle
    ..attestRun = agentRunGateway.mcpScopeFor
    // Besides this listener's loopback address, the only `Host` the MCP
    // surface answers: the configured public URL's host.
    ..publicHosts = () => [
      if (Uri.tryParse(config.publicUrl)?.host case final host?
          when host.isNotEmpty)
        host,
    ];
  agentSpaces.openRuns = agentRunGateway.openRuns;
  // Server-owned LLM provider credential store (the "brain"): UI-saved API keys
  // and OAuth tokens persist to a 0600 JSON file under the data dir, with the
  // process environment as a read-only fallback. The SAME instance backs both
  // the harness dispatch and the `providers.*` RPC ops so a key saved over RPC
  // is immediately usable by a dispatched agent.
  final harnessCreds =
      // The demo's connected providers carry obviously-fake keys so Settings
      // and the model picker have accounts to show. Any other provider id
      // answers `method: none` with no secret, and the inert provider throws
      // if a run ever tries to spend one.
      demo?.credentials ??
      harnessCredentialStore ??
      CompositeProviderCredentialStore([
        FileProviderCredentialStore(
          dataDir: config.dataDir,
          onWarning: (message) => CcHostLog.warning('credentials: $message'),
        ),
        EnvProviderCredentialStore(),
      ]);
  // Server-owned OAuth broker: runs the browser-login flows (PKCE + loopback),
  // persists tokens into the same credential store and refreshes them before
  // expiry for dispatched harness runs.
  // `dataDir` lets device-code flows (Kimi Code) keep a stable device identity
  // across restarts instead of re-registering as a new device every launch.
  final harnessOAuthBroker = HarnessOAuthBroker(
    store: harnessCreds,
    dataDir: config.dataDir,
  );
  // The models.dev catalog, whose load started at the top of boot: the
  // wiring below reads it synchronously, so this is where it is collected.
  final catalogStartedAt = DateTime.now();
  _bootMark('loading harness model catalog');
  final catalogFailure = await modelCatalogLoad;
  if (catalogFailure != null) {
    CcHostLog.warning(
      'cc_server: harness model catalog load failed: $catalogFailure',
    );
  }
  _bootDone('loading harness model catalog', catalogStartedAt);
  modelCatalogService.startBackgroundRefresh();
  // Per-model overrides (Settings → Model providers → edit model): the sync
  // in-memory view the dispatch modelResolver consults, refreshed from the
  // credential store once here and kept current by the providers.* ops.
  final harnessModelOverrides = HarnessModelOverrideCache(
    credentials: harnessCreds,
  );
  await harnessModelOverrides.refresh();
  // PRD 23 Layer 3: attach the budgeted, inert LLM reviewer to the scan gate now
  // that the provider deps exist. It picks the cheapest recent model, runs one
  // tool-less completion with a hard timeout and only tightens a passing
  // verdict. A provider outage throws → the adapter keeps the static verdict.
  skillScanner.llmReview = (bundle, staticResult) => SkillLlmReviewRunner(
    credentials: harnessCreds,
    catalog: modelCatalogService.catalogSync(),
    refresher: harnessOAuthBroker,
  ).review(bundle, staticResult);
  // fff (Rust) powers every fuzzy file search on this server — the Explorer's
  // search (RepoIdeDataService below) and the harness `read`/`file_search`
  // tools share this one instance, so its per-root scan caches are warm across
  // surfaces. It resolves `libfff_c` from the server's data dir or the
  // bundle's `lib/` (where the build hook ships it). The native is REQUIRED
  // (the boot preflight above refused to start without it); a load failure at
  // search time surfaces as an RPC error, never a silent pure-Dart degrade.
  // The unfiltered Explorer tree still uses the cached Dart walk (fff has no
  // list-all surface — a functional gap, not a fallback).
  final ideFileSearch = FffFileSearch(
    appSupportRoot: () async => Directory(config.dataDir),
    onLog: (tag, message, [error, stackTrace]) => CcHostLog.info(
      'cc_server file-search[$tag]: $message${error == null ? '' : ' ($error)'}',
    ),
  );
  // In-flight transcript lane, shared by space turns (keyed by message id) and
  // subagent runs (keyed by run id). Constructed here rather than next to the
  // relay wiring below because the dispatch adapter's subagent recorder needs it.
  final streamRegistry = ActiveStreamRegistry();
  // Original repo checkouts, resolved per workspace: sandbox deny-write rules
  // for every dispatch AND the protected-paths input the context-inspection
  // service rebuilds the harness tool surface with. One closure, so the run
  // and the explorer can never disagree about what is protected.
  Future<List<String>> protectedPathsResolver(String workspaceId) async {
    final repos = await workspaceRepository
        .watchReposForWorkspace(workspaceId)
        .first;
    return [for (final r in repos) r.path];
  }

  final claudeSessions = ClaudeSessionRuntime(dataDir: config.dataDir);
  final claudeUsageCache = claudeSessions.usageCache;

  agentDispatch = SandboxedAgentDispatchAdapter(
    // Injecting the LOOP (not a fake dispatch port, and not just a scripted
    // provider) is what makes a public demo safe: the dispatch path builds its
    // REAL tool surface, so a scripted model emitting a `bash` call would
    // really run bash. A scripted loop ignores the tools and the provider
    // entirely — zero tools execute — while every persistence path around it
    // (run logs, transcript segments, the live stream, cost accounting,
    // `AgentRunCompleted`) behaves exactly as on a real run.
    agentLoop: demo?.agentLoop ?? const AgentLoopRunner(),
    // Belt: harness-only, so any other `cliName` resolves to null and fails
    // with "No execution backend" rather than reaching for a CLI.
    backendRegistry: demo?.backendRegistry,
    harnessProviderFactory:
        demo?.harnessProviderFactory ?? const HarnessProviderFactory(),
    // See the sandbox probe above: `sandbox` covers claudeCli,
    // `sandboxManager` covers ACP + the harness `bash` tool. Both fall back to
    // the previous unsandboxed behaviour on a host that cannot sandbox.
    sandbox: useNativeSandbox ? nativeSandbox : NoSandboxAdapter(),
    sandboxManager: useNativeSandbox ? sandboxManager : null,
    writableWorktrees: agentWritableWorktrees(
      worktrees: isolatedRepoRepository,
      members: membershipRepository,
      accountableHuman: githubClients.accountableHuman,
    ),
    spaceRepos: agentRunSpaceRepos(
      worktrees: isolatedRepoRepository,
      linkedRepos: (workspaceId) =>
          workspaceRepository.watchReposForWorkspace(workspaceId).first,
    ),
    // With no backend, only runs the server owner is accountable for start.
    hostExecution: hostExecutionGate(
      posture: hostExecutionPosture,
      serverOwnerUserId: ownerUserId,
      accountableHuman: githubClients.accountableHuman,
      mcpServers: mcpServerRunAccess.forRun,
    ),
    // Asks once per worktree whether agents may run the tools a repo installs
    // for itself, then re-opens exec for exactly that tree.
    execGrantService: execGrantService,
    // Lets `terminate()` and the silence watchdog actually STOP the agent's
    // child process (they used to only stamp the run row failed, leaving the
    // CLI running and its sandbox handle held forever).
    processControl: const ProcessControlService(),
    // The harness `read` (did-you-mean on missing paths) + `file_search`
    // tools run on the same fff engine as the Explorer search.
    fileSearch: CcNativesFileSearchPort(fileSearch: ideFileSearch),
    // Two-tier tool surface: a small resident set plus a name index of the
    // rest, which load on first use. `--tool-deferral=off` restores the
    // pre-deferral request byte for byte.
    toolDeferralEnabled: config.toolDeferralEnabled,
    // Code mode: a run has `repl` while the service's runner passes its
    // self-test; a null service (no runner, a public demo) gives none.
    codeExecutions: codeMode.service,
    codeModeLimits: codeModeSettings.limitsFor,
    // UAC approvals for prompt-tier commands + escalations, threaded to the
    // harness/dispatch session. Shares the registry above so the harness path
    // and MCP tools surface approvals through the same client-facing queue;
    // without it the dispatch path fails closed and denies gated actions.
    confirmationPort: confirmationPort,
    // The `ask_user` tool: a structured question rendered in the conversation,
    // blocking the run until a human answers. Same instance the RPC catalog
    // resolves the answer through.
    agentQuestionPort: agentQuestions,
    // Externalizes tool-result screenshots so the transcript carries a
    // reference the `/blob` route resolves, not megabytes of base64 in a
    // message row.
    blobStore: blobStore,
    mediaRenderer: mediaRenderer,
    // Diagnostics, navigation and rename. The real payoff is that `write` and
    // `edit` come back carrying the compiler's opinion, so an agent finds out
    // it broke the build at the moment it broke it.
    lspSupervisor: lspSupervisor,
    agentHooksRoot: agentHooksRoot(config.dataDir),
    // Structural search and rewrite over the tree-sitter we already link.
    astParsers: astParsers,
    // True resume: the next run reads the model's own earlier reasoning and
    // the actual bytes its tools returned.
    transcriptStore: transcriptStore,
    toolOutputStore: toolOutputStore,
    scriptPast: codeMode.scriptPast,
    claudeSessionStore: claudeSessionStore,
    claudeContextWindowOf: claudeCodeModels.contextWindowOf,
    onClaudeUsageWindows: claudeUsageCache.observe,
    claudeSessionSettings: claudeSessions.settings.read,
    claudeIdleCompactor: claudeSessions.compactor,
    llmCallRecordRepository: llmCallRecordRepository,
    // The `debug` tool: a stopped frame answers every question about that
    // moment at once, where a print statement answers one and costs a run.
    debugSupervisor: debugSupervisor,
    // Where an `eval` kernel runs. THE ENCLOSURE WHEN THE CONVERSATION HAS
    // ONE: a persistent interpreter driven by a model reading an untrusted
    // repo is precisely the shape the enclosure-only rule exists for — a
    // one-shot `bash` call at least ends, while a kernel is a shell that
    // remembers. It does NOT boot a rig to get there, for the same reason a
    // rig tab never auto-starts: an expensive surprise is worse than running
    // on the host, and this way the fallback is a decision made in the open.
    kernelLauncherFactory:
        ({
          required String workingDirectory,
          required ToolProcessLauncher hostProcesses,
          String? workspaceId,
          String? conversationId,
        }) async {
          if (workspaceId != null && conversationId != null) {
            final transport = enclosureService?.execTransportFor(
              workspaceId: workspaceId,
              conversationId: conversationId,
            );
            if (transport != null) {
              return RigKernelLauncher(
                transport: transport,
                guestWorkingDirectory: kSmolvmGuestWorkdir,
              );
            }
          }
          return HostKernelLauncher(
            workingDirectory: workingDirectory,
            processes: hostProcesses,
          );
        },
    // Unified action guardrails (PRD 24 §3): the SAME guard the MCP + repo-op
    // dispatchers use now gates the BUILT-IN harness loop by declared effect
    // class — the path bridged MCP tools take (they bypass the MCP dispatcher).
    actionGuard: actionGuard,
    agentRunGateway: agentRunGateway,
    environments: lateEnvironments,
    // The same fail-closed gate the install path uses, so a repo's own skills
    // pass a verdict before they are projected into an agent's overlay: they
    // are cloned content whose frontmatter is autoloaded into a prompt.
    skillScanner: skillScanner,
    agentRepository: agentRepository,
    runLogRepository: agentRunLogRepository,
    // `/goal` records the invocation as the conversation's working goal so the
    // General pane shows it as the accordion the todos nest beneath.
    // Subagent activity timelines: the child loop's events fold into transcript
    // segments streamed under the CHILD run id (same registry a parent turn
    // uses, so the relay and client renderers work unchanged) and flushed to
    // `transcripts` for replay after the run ends.
    runTranscriptRecorder: RunTranscriptRecorder(
      registry: streamRegistry,
      repo: runTranscriptRepository,
      onWarn: (message) => CcHostLog.info('cc_server run-transcript: $message'),
    ),
    eventBus: eventBus,
    // Per-space autonomy dial (PRD 16 §12): consulted by the harness's
    // approval gate — proposeOnly denies gated tools, actFreely pre-approves,
    // unset/actWithApproval keeps the fail-closed gate.
    autonomyResolver: _spaceAutonomy(workspaceDbs),
    // Built-in harness (AdapterTransport.harness): expose CC's MCP tools to
    // the agent loop as first-class tools and resolve LLM provider keys from
    // the server-owned credential store (UI-saved keys/OAuth + env fallback).
    mcpRegistry: mcpRegistry,
    harnessCredentialStore: harnessCreds,
    harnessCredentialRefresher: harnessOAuthBroker,
    // Parks a harness run with no credential for its provider instead of
    // ending the turn, and re-mirrors a Claude Code account's Keychain
    // credential so the sign-in probe can see a `claude auth login` that
    // happened in a terminal.
    credentialGate: credentialGate,
    syncClaudeCredential: (accountId) =>
        claudeAccountStore.syncCredentialFromKeychain(accountId),
    modelResolver: (qualified) => harnessModelOverrides.resolve(
      modelCatalogService.catalogSync().resolve,
      qualified,
    ),
    // Who a run's commits name: the person who asked for it (their
    // forge-verified address, their signing key), or the agent when nobody
    // did. The gateway enforces it.
    resolveCommitIdentity: agentCommitIdentities.forRun,
    // Resolves the run worktree's origin coordinates so the broker mints a
    // repo-scoped GitHub App installation token for exactly that repo. Agent
    // runs never carry a member's personal GitHub token: forge authentication
    // uses the App, independently of the human's Git authorship. Only the
    // per-actor RPC lane authenticates as a person.
    repoInspector: const GitRepoInspector(),
    // Original repo checkouts become sandbox deny-write rules in every mode:
    // agents only ever write in their per-conversation CoW worktrees and the
    // registered checkout (`repos.path`) stays untouchable even under macOS
    // Seatbelt's blanket `$HOME` write allowance.
    protectedPathsResolver: protectedPathsResolver,
    // Point the spawned `claude` at THIS server's own loopback MCP HTTP
    // endpoint so server-run agents get the `mcp__*` tool surface — crucially
    // `submit_output`, which writes a pipeline run's structured output so the
    // step resume listener can harvest it and advance. Without this, an
    // agent-dispatching pipeline step ends but fails harvest (no payload). The
    // resolver is per-session: it force-starts the loopback MCP server
    // (idempotent, independent of the user-facing enable toggle) and hands the
    // agent the run's own secret and nothing else. The server derives the
    // run's workspace, agent, conversation and space from that secret, so the
    // identity arguments here are not sent. A run with no gateway lease gets
    // no MCP config.
    mcpServersResolver:
        ({workspaceId, agentId, conversationId, spaceId, runToken}) =>
            mcpControl.agentMcpServersForDispatch(runToken: runToken),
    mcpConfigPathResolver:
        (cwd, {workspaceId, agentId, conversationId, spaceId, runToken}) =>
            // `.absolute` guards against a relative cwd reaching the spawned
            // agent: `claude` resolves `--mcp-config` against ITS cwd, so a
            // relative path would double (`<cwd>/<relative>/.mcp.json`).
            mcpControl.writeAgentMcpConfig(
              File('$cwd/.mcp.json').absolute,
              runToken: runToken,
            ),
  );
  // A script an external adapter's run makes through the MCP endpoint: its
  // nested calls reach that run's own transcript through the adapter.
  mcpDispatcher.nestedEvents = agentDispatch.emitToRun;
  // Dispatch-time prompt context (memory preamble + conversation history) and
  // the conversation-mode resolver, so server-run agents get the same context
  // on every host that embeds this runtime.
  // The on-device [embeddingService] backs semantic ranking of both the memory
  // shortlist and conversation history once the model is installed; it degrades
  // to keyword/verbatim (guarded by `isReady`) until then.
  final conversationModeResolver = DbModeResolver(workspaceDbs);
  final memoryContextUseCase = BuildMemoryContextUseCase(
    policyRepository: memoryPolicyRepository,
    workingMemoryRepository: agentWorkingMemoryRepository,
    factRepository: memoryFactRepository,
  );
  final conversationContextUseCase = BuildConversationContextUseCase(
    messagingRepository: messagingRepository,
    conversationRepository: conversationRepository,
    embeddingPort: embeddingService,
    // The prompt only keeps a budgeted tail, the summaries, and one
    // transcript. Do not load every older turn to build that.
    contextHistory: messagingRepository.dispatchContextHistory,
  );
  // ONE rift registry for every managed copy on this host — conversation
  // worktrees and PR worktrees alike. It has to be one file: rift's marker lives
  // in the SOURCE repo (`<repo>/.rift`) and names an entry id, so a second
  // registry looking at the same repo sees a marker it doesn't know
  // (`marker_mismatch` / `unknown_marker`) and every provision for that repo
  // fails. Two registries meant whichever surface reached a repo first silently
  // locked the other one out of copy-on-write.
  final riftClient = RiftClient(
    dylibPaths: nativeLibraryCandidates(
      'rift_ffi',
      appSupportRoot: config.dataDir,
    ),
    databasePath: paths.riftRegistryPath(),
  );
  final repoIsolation = RiftRepoIsolationAdapter(
    rift: riftClient,
    git: const ProcessGitCommandAdapter(),
    // Uncommitted work found on the teardown path is captured HERE, as a
    // patch plus a copy of the untracked files — under the data dir, never in
    // a checkout. It used to be committed inside the worktree and labelled
    // with a `rescue/*` branch, which is a write into the operator's own repo
    // for every backend that shares its object store.
    wipRescueDir: p.join(config.dataDir, 'wip_rescues'),
  );
  // Per-conversation worktree + per-agent overlay provisioning. Without this
  // dispatch falls back to the agent global dir (no overlay / misplaced
  // `.mcp.json`). rift CoW is the sole backend (same native resolve paths as
  // other libs); CoW failure fails the provision — never `git worktree` into
  // the operator checkout. `isolatedRepoRepository` is the worktree registry.
  // Worktree provision/archive tasks run at provision/teardown; history in
  // `environment_runs`.
  // Filled in once the environment service exists: the provisioner is built
  // long before terminals and rigs are.
  final lateWorktreeTasks = LateWorktreeTasks();
  final spaceProvisioningLog = InMemorySpaceProvisioningLog();
  final conversationProvisioner = RepoWorkspaceProvisioner(
    provisioningLog: spaceProvisioningLog,
    filesystem: workspaceFilesystem,
    isolation: repoIsolation,
    registry: isolatedRepoRepository,
    // `provision` tasks run right after a fresh worktree is registered (a
    // failure fails the provision); `archive` tasks before one is destroyed.
    worktreeTasks: demo != null ? null : lateWorktreeTasks,
    workspaces: servedWorkspaces,
    githubToken: (workspaceId, repo) => githubAutomation.repoToken(
      workspaceId,
      repo.remoteOwner,
      repo.remoteName,
      GitHubTokenScope.read,
    ),
    // The workspace's own branch-name convention, read from its settings
    // store. This used to be hardcoded to the built-in default, so the
    // pipeline configured in the UI had never reached the only code that
    // consumes it — the setting was inert, not merely device-local.
    branchTemplate: (workspaceId) async =>
        await workspaceSettingsRepository.get(workspaceId, 'branch_template') ??
        BranchTemplateResolver.defaultTemplate,
    // Lets the cleanup sweep reclaim worktrees (and conversation folders) whose
    // space is gone. `SpaceDeleted` handles the live path; this catches the
    // ones it missed — server down at deletion time, or a row removed directly.
    spaceExists: (workspaceId, spaceId) async =>
        await messagingRepository.getSpaceById(workspaceId, spaceId) != null,
    // What this space is SUPPOSED to check out, resolved from the space rather
    // than from whichever call site happens to be provisioning it.
    //
    // `SpaceProvisioningService` passed a scope at creation; `AgentDispatchService`
    // passes none on every dispatch, and "none" used to mean "every repo in the
    // workspace, on its default branch". So a PR review space scoped to one repo
    // at the PR head grew a full clone of every OTHER workspace repo the moment
    // an agent was sent into it — three reviewers, three times over.
    spaceCheckoutScope: (workspaceId, spaceId) async {
      final assoc = await reviewSpaceRepository
          .watchBySpace(workspaceId, spaceId)
          .first;
      if (assoc != null) {
        // A PR space checks out the repo under review at the PR head, plus the
        // repos added to it by name (an environment role that needs a second
        // repo) on their own branch. No selection never widens it to every
        // workspace repo.
        final linked = await workspaceRepository
            .watchReposForWorkspace(workspaceId)
            .first;
        final added = await workspaceDbs
            .of(workspaceId)
            .spaceRepoDao
            .repoIdsForSpace(workspaceId, spaceId);
        return SpaceCheckoutScope(
          repoIds: {
            for (final r in linked)
              if ('${r.remoteOwner}/${r.remoteName}' == assoc.repoFullName)
                r.id,
            ...added,
          },
          prHeadRef: 'refs/pull/${assoc.prNumber}/head',
          prHeadRepoFullName: assoc.repoFullName,
          prBranch: 'pr/${assoc.prNumber}',
        );
      }
      final db = workspaceDbs.of(workspaceId);
      final row = await db.messagingDao.getSpaceById(spaceId);
      // `noRepos` is "explicitly none" and must not read as "no selection".
      if (row?.noRepos ?? false) {
        return const SpaceCheckoutScope(repoIds: <String>{});
      }
      final selected = await db.spaceRepoDao.repoIdsForSpace(
        workspaceId,
        spaceId,
      );
      if (selected.isEmpty) {
        return null;
      }
      // The base each repo's worktree is cut from, for the repos that pin one.
      // A pipeline node names it per repo (`repoId@branch`); everything else
      // leaves it absent and takes the repo's own default branch.
      final branches = await db.spaceRepoDao.repoBranchesForSpace(
        workspaceId,
        spaceId,
      );
      return SpaceCheckoutScope(
        repoIds: selected.toSet(),
        repoBranches: branches,
      );
    },
    stacks: spaceStackRepository,
  );
  // Claude Code logins, one directory each under `<dataDir>/claude-accounts/`.
  //
  // The bootstrap is what keeps this change invisible on an installed machine.
  // Runs used to reach the operator's keychain credential — or rather, they
  // tried: every sandbox profile denies reads under `~/Library/Keychains`, and
  // a denied keychain lookup returns "item not found" rather than an error, so
  // Claude Code reported `Not logged in` on a machine where the operator was
  // signed in. Now that runs read a config dir instead, seeding the first
  // account from that same keychain item is the difference between the fix
  // landing silently and the fix logging everyone out on upgrade.
  // Which harness credentials are out of quota. Persisted so a rotation does
  // not re-enter a spent key on every dispatch and pay a 429 to relearn it.
  final credentialCooldowns = CredentialCooldownStore(dataDir: config.dataDir);
  claudeAccountStore = ClaudeAccountStore(
    dataDir: config.dataDir,
    // The tightest window decides: whichever of the 5-hour and weekly limits
    // is closest to spent is the one that will stop a run first, so it is the
    // one the rotation must skip on.
    probeUsage: (configDir) async {
      final usage = await claudeUsageCache.get(configDir);
      // A per-token account has no windows, only a credit cap — and a cap that
      // is spent stops runs exactly like a closed window does, so it has to be
      // part of the same headroom answer or the rotation would keep choosing
      // an account that can no longer pay.
      final spend = usage.spend;
      var worst = spend != null && spend.hasLimit ? spend.usedFraction : null;
      DateTime? resetsAt;
      for (final w in usage.windows) {
        if (worst == null || w.usedFraction > worst) {
          worst = w.usedFraction;
          resetsAt = w.resetsAt;
        }
      }
      if (worst == null) {
        return null;
      }
      return (usedFraction: worst, resetsAt: resetsAt);
    },
  );
  // Durable goals (`/goal`): see ServerGoals for the three wiring steps.
  final serverGoals = ServerGoals(
    goals: DaoAgentGoalRunRepository(workspaceDbs),
    conversations: conversationRepository,
    filesystem: workspaceFilesystem,
    todos: todoRepository,
  );
  // Learning from finished work (`/refine`, proposals) and `goal.pursue`.
  final learning = ServerLearning(
    goals: serverGoals,
    workspaceDbs: workspaceDbs,
    conversations: conversationRepository,
    messages: messagingRepository,
    agents: agentRepository,
    runLogs: agentRunLogRepository,
    facts: memoryFactRepository,
    policies: memoryPolicyRepository,
    notes: agentWorkingMemoryRepository,
    repos: repoRepository,
    reposExposedBy: spaceRepoAccess.exposedBy,
    pipelineRuns: pipelineRunRepository,
    filesystem: workspaceFilesystem,
    scanner: skillScanner,
    eventBus: eventBus,
    workspaceIds: () async => [
      for (final row in await globalDb.workspaceRegistryDao.getAll()) row.id,
    ],
  );
  Future<AccountPoolOrder> resolveHarnessRotation({
    String? workspaceId,
    String? agentId,
    required String providerId,
    required List<String> credentialIds,
  }) => resolveHarnessRotationOrder(
    settings: workspaceSettingsRepository,
    cooldowns: credentialCooldowns,
    workspaceId: workspaceId,
    agentId: agentId,
    providerId: providerId,
    credentialIds: credentialIds,
  );
  Future<void> onHarnessCredentialExhausted({
    required String providerId,
    required String credentialId,
  }) => credentialCooldowns.mark(providerId, credentialId);
  Future<ClaudeAccountPlan?> resolveClaudeConfigDir({
    String? workspaceId,
    String? conversationId,
    String? agentId,
    String? accountId,
    String? workingDirectory,
  }) async {
    // Most-specific scope wins, the same order guardrails resolve in:
    // the agent's own pool, then the workspace's. An explicit
    // `accountId` is more specific than either and short-circuits both.
    // The same reader the harness lane uses — one place pools resolve.
    final read = await readAccountPool(
      workspaceSettingsRepository,
      workspaceId: workspaceId,
      agentId: agentId,
      lane: AccountPoolLanes.claudeCode,
    );
    final pool = read.pool;
    final cursorKey = read.cursorKey;
    final cursor = read.cursor;
    final plan = await claudeAccountStore.resolveForDispatch(
      pool: pool,
      pinnedAccountId: accountId,
      cursor: cursor,
    );
    if (plan.allSpent != null) {
      return ClaudeAccountPlan(
        accounts: const [],
        refusal: plan.allSpent,
      );
    }
    // Persist the round-robin position BEFORE the run, so two dispatches
    // racing still land on different accounts — writing it after would
    // let both read the same cursor and pick the same one.
    final next = plan.nextCursor;
    if (next != null &&
        workspaceId != null &&
        cursorKey != null &&
        next != cursor) {
      await workspaceSettingsRepository.set(
        workspaceId,
        cursorKey,
        '$next',
      );
    }
    // Answer Claude Code's interactive gates before the run needs them.
    // Every candidate, not just the first: the fallback chain switches
    // accounts mid-run, and an unprepared fallback fails exactly like the
    // account it replaced. See [ClaudeAccountStore.prepareForRun].
    for (final candidate in plan.candidates) {
      await claudeAccountStore.prepareForRun(
        accountId: candidate.accountId,
        workingDirectory: workingDirectory ?? '',
      );
    }
    return ClaudeAccountPlan(
      accounts: plan.candidates,
      onExhausted: ({required accountId, resetsAt}) =>
          claudeAccountStore.markRateLimited(accountId, until: resetsAt),
      onAuthFailed: ({required accountId, reason}) =>
          claudeAccountStore.markAuthFailed(accountId, reason: reason),
    );
  }
  final agentDispatchService = AgentDispatchService(
    agentDispatch: agentDispatch,
    dispatchUseCase: DispatchAgentUseCase(
      agentRepo: agentRepository,
      memoryContextUseCase: memoryContextUseCase,
      conversationContextUseCase: conversationContextUseCase,
      modeResolver: conversationModeResolver,
      goalTurnText: learning.turnTexts,
      codeExecutions: codeMode.service,
    ),
    runLogRepo: agentRunLogRepository,
    // Builds the per-agent overlay cwd (AGENTS.md + .agents + repos symlinks)
    // under `spaces/<spaceId>/agents/<slug>/`; degrades to the agent
    // dir when no workspace/space is in play.
    repoProvisioner: conversationProvisioner,
    // Process-global agent registry — tracks live subagents on the headless
    // server so the work-aware roster is populated there too.
    registry: AgentRegistryImpl.global(),
    // Heal the dispatched agent's global skill links at dispatch time so the
    // per-agent overlay's `.agents` symlink resolves the current skill set.
    filesystemPort: workspaceFilesystem,
    // Serialize same-working-directory dispatches (path-lock queue →
    // `waiting_local_directory`). The overlay cwd is per agent and
    // conversation, so only a second run of one agent in one conversation
    // waits; conversations in a space run in parallel.
    pathLock: PathLockManager(),
    eventBus: eventBus,
    // Per-adapter launch argv + env from the install-wide settings store.
    // This callback existed but was never passed here, so the adapter args and
    // env overrides configured in settings reached nothing — editing them was
    // a no-op. Server-scoped because argv is executed on THIS host.
    adapterLaunchOverrides: (adapterId) async {
      final args = await serverSettingsRepository.get(
        'adapter_args_$adapterId',
      );
      final env = await serverSettingsRepository.get('adapter_env_$adapterId');
      return (args: _splitAdapterArgs(args), env: _decodeAdapterEnv(env));
    },
    // Which Claude Code login a run signs in as. Server-scoped like the launch
    // overrides above — the account directories are on THIS host.
    //
    // Reading the conversation's pin HERE rather than at each call site is
    // what makes the composer's choice apply to every way a run can start:
    // a chat turn, a ticket, a pipeline step, the goal supervisor. None of
    // them has to know the feature exists.
    // The harness half of account pools. Same vocabulary as the Claude Code
    // lane — an ordered set plus a strategy, resolved agent-then-workspace —
    // but a different mechanism underneath: the harness owns the LLM call, so
    // `FallbackProvider` swaps credential mid-stream and all this decides is
    // which one LEADS the chain.
    resolveHarnessRotation: resolveHarnessRotation,
    onHarnessCredentialExhausted: onHarnessCredentialExhausted,
    // Parks a run whose Claude Code accounts are all out of headroom (or all
    // signed out) and re-resolves the plan once one is usable again, so the
    // resumed run reaches the sandbox with a directory the profile allows.
    credentialGate: credentialGate,
    limitParks: () => runQueues.limitParksOrNull,
    resolveClaudeConfigDir: resolveClaudeConfigDir,
  );
  stopDemoRuns = (workspaceId) => stopRunsOfWorkspace(
    workspaceId,
    runLogs: agentRunLogRepository,
    stopRun: agentDispatchService.stopRun,
  );
  // Anchored compaction + tool-output pruning maintenance after each turn.
  // Defaults to the deterministic structural summarizer (LLM-free, lossless of
  // decisions); swap in an LLM/vision-backed [ConversationSummarizerPort] to
  // upgrade to true anchored summaries.
  final conversationCompactionService = ConversationCompactionService(
    repo: messagingRepository,
    summarizer: const StructuralConversationSummarizer(),
    embeddingPort: embeddingService,
  );
  final agentStreamProcessor = AgentStreamProcessor(
    agentDispatchService: agentDispatchService,
    repo: messagingRepository,
    streamRegistry: streamRegistry,
    eventBus: eventBus,
    compactionService: conversationCompactionService,
    // Per-turn git snapshots so a conversation revert can roll back the
    // worktree filesystem, not just the transcript. A demo runs no git: its
    // snapshot trees are plain directories, and `rev-parse` walks UP, so a
    // data dir inside a checkout would hand a visitor's revert
    // (`checkout-index -a -f`) that checkout.
    snapshotPort: demo == null ? const ProcessGitSnapshotAdapter() : null,
    // Tool-only flushes store the transcript without rewriting the list
    // projection, so the open chat does not rebuild on every tool call.
    flushMessage: messagingRepository.flushStreamingMessage,
    toolActivity: serverGoals.toolActivity,
  );
  // `late`: the goal command handler wired into MessagingService routes into
  // the supervisor, which needs the messaging service and the run queues.
  final agentGoalRunRepository = serverGoals.goals;
  late final GoalSupervisor goalSupervisor;
  // One tool-less prompt on any adapter, with none of a dispatch's machinery
  // but its sandbox for an ACP CLI (the dispatch's own confinement).
  //
  // A demo knows no adapter, resolves no binary and builds only the inert
  // provider, so every completion is a quiet "unavailable". The runner follows
  // the workspace's `content-synthesizer` agent, which a visitor can create
  // with `agents.create`. Without this, their first chat message
  // (auto-titling), `/btw` or `/goal` spawned `claude -p` / an ACP CLI on the
  // public host when one was on PATH, or sent the transcript to a real
  // provider endpoint under the fictional demo credential.
  final adapterOneShotRunner = demo == null
      ? AdapterOneShotRunner(
          credentials: harnessCreds,
          confinement: agentDispatch.oneShotConfinement,
          refresher: harnessOAuthBroker,
          resolveClaudeConfigDir: resolveClaudeConfigDir,
          resolveHarnessRotation: resolveHarnessRotation,
          onHarnessCredentialExhausted: onHarnessCredentialExhausted,
          runLogRepo: agentRunLogRepository,
          agentDir: workspaceFilesystem.agentDir,
        )
      : AdapterOneShotRunner(
          credentials: harnessCreds,
          confinement: agentDispatch.oneShotConfinement,
          factory: demo.harnessProviderFactory,
          resolveBinary: (_) async => null,
          adapters: const [],
        );
  // The workspace's content synthesizer agent (its runner, model, persona and
  // system prompt, read per call) writes titles, side answers and goal
  // objectives. A workspace without one has those features off — no fallback.
  final contentSynthesizer = ContentSynthesizerResolver(agentRepository);
  // Automatic conversation titling: names a conversation once its first human
  // message lands.
  final conversationTitleService = ConversationTitleService(
    runner: adapterOneShotRunner,
    synthesizer: contentSynthesizer,
    conversationRepo: conversationRepository,
    messagingRepo: messagingRepository,
    // The opening and a bounded tail of the newest turns. Neither loads the
    // whole transcript.
    firstHumanContent: messagingRepository.firstHumanContent,
    recentMessages: messagingRepository.sideChannelMessages,
  );
  // `/handoff`, `/btw`, `/omfg`: one question ABOUT the conversation that is
  // never added to it. Runs on the SAME content synthesizer as conversation
  // titling — a side question that silently used a different model would be a
  // surprise on the bill.
  final conversationSideChannelService = ConversationSideChannelService(
    repo: messagingRepository,
    runner: adapterOneShotRunner,
    synthesizer: contentSynthesizer,
    // The prompt keeps the newest 60k characters. Do not load every
    // transcript to build that window.
    sideChannelMessages: messagingRepository.sideChannelMessages,
  );
  // Turns a rough request into an objective an agent can pursue for hours
  // without supervision. On the same content synthesizer: anything wanting a
  // single short completion on the workspace's chosen model belongs here.
  final guidedGoalService = GuidedGoalService(
    runner: adapterOneShotRunner,
    synthesizer: contentSynthesizer,
  );
  // Declared ahead of MessagingService because the two point at each other: the
  // provisioning service reads the messaging repositories, and messaging routes
  // "stop preparing this space" into the provisioning service.
  late final SpaceProvisioningService spaceProvisioningService;
  // Schedules, loops and watches (`/loop`, `/schedule`, `wake_me`); attached
  // to the wake queue below.
  final wakeRules = ServerWakeRules(
    workspaceDbs: workspaceDbs,
    workspaceActive: (id) async =>
        await globalDb.workspaceRegistryDao.getById(id) != null,
    conversations: conversationRepository,
    agents: agentRepository,
    messaging: messagingRepository,
    settings: workspaceSettingsRepository,
    goals: agentGoalRunRepository,
    runLogs: agentRunLogRepository,
    repos: repoRepository,
    spaceData: spaceData,
    repoAccess: repoAccess,
    tickets: ticketRepository,
    pipelineRuns: pipelineRunRepository,
    eventBus: eventBus,
    mcpRegistry: mcpRegistry,
    cacheTtl: claudeSessions.compactor.cacheTtlFor,
  );
  final personCommand = learning.personCommand(
    supervisor: () => goalSupervisor,
    wakeRules: wakeRules.command,
  );
  final messagingService = MessagingService(
    messagingRepository,
    // Reply routing must not read every transcript. The two lookups are
    // index reads; the message bodies stay on disk until a run actually
    // needs them.
    dispatchReplyHints: messagingRepository.dispatchReplyHints,
    latestPlanMessage: messagingRepository.latestPlanMessage,
    agentRepo: agentRepository,
    // Resolves the space's standing conversation for dispatches that name none
    // (a ticket, a pipeline step, the chat bridge): conversations own their
    // uuid, so there is no space-id aliasing left to guess with.
    conversationRepo: conversationRepository,
    agentDispatchService: agentDispatchService,
    streamRegistry: streamRegistry,
    streamProcessor: agentStreamProcessor,
    eventBus: eventBus,
    // Forced out-of-band compaction (`/compact`) routes through the same
    // service the post-turn auto-maintenance uses.
    compactionService: conversationCompactionService,
    // The side channel behind `/handoff`, `/btw` and `/omfg`.
    sideChannelService: conversationSideChannelService,
    guidedGoalService: guidedGoalService,
    // Automatic conversation titling (see ConversationTitleService above).
    titleService: conversationTitleService,
    // Gives an attached picture or file a body an agent can open: the blob the
    // composer uploaded is written into the space's own `attachments/` dir and
    // each `@[file:…]` token in the dispatched prompt is replaced by that
    // file's path. Without it a run is handed the names of files it was never
    // given — the sender's own paths mean nothing here, and no adapter can
    // resolve a `blob:sha256:` reference.
    promptAttachments: SpacePromptAttachments(
      blobStore: blobStore,
      spaceDir: workspaceFilesystem.spaceDir,
    ).resolve,
    resolveDocumentContexts: ({
      required workspaceId,
      required senderUserId,
      required entityRefs,
    }) async {
      final seen = <String>{};
      final resolved = <MentionedDocumentContext>[];
      for (final ref in entityRefs) {
        if (ref.type != EntityRefType.document || !seen.add(ref.id)) {
          continue;
        }
        try {
          final detail = await documentService.getDetail(
            workspaceId: workspaceId,
            actor: RebacSubject.user(senderUserId),
            documentId: ref.id,
          );
          resolved.add(MentionedDocumentContext.fromDocument(detail.document));
        } on NotFoundException {
          // Omitted: document does not exist, was deleted, or is hidden from sender.
        } on DocumentPermissionDeniedException {
          // Fail-closed: never inject documents the sender cannot view.
        }
      }
      return resolved;
    },
    // Stopping a space's preparation (the pipeline step that owned it was
    // cancelled, or a human pressed stop in the space) kills the running clone
    // rather than only stopping whoever was waiting for it.
    cancelProvisioning: ({required workspaceId, required spaceId}) =>
        spaceProvisioningService.cancel(
          workspaceId: workspaceId,
          spaceId: spaceId,
        ),
    // Programmatic "user" messages (pipeline steps, team dispatch) with no
    // acting human are attributed to the server owner — never a sentinel.
    resolveDefaultUserId: () async => ownerUserId,
    // While a human holds a take-over on a conversation, new dispatches into
    // it are refused (PRD 16 §8 — no auto-resume into a half-finished edit).
    dispatchBlocked: (workspaceId, spaceId) async =>
        await takeoverHolder.value?.isActive(workspaceId, spaceId) ?? false,
    // Human `@handle` mention resolution (PRD 16 §15): membership rows joined
    // to user records, so any `@token` that isn't an agent matches a teammate.
    listMembers: (workspaceId) async {
      final members = <MentionableMember>[];
      for (final m in await membershipRepository.getForWorkspace(workspaceId)) {
        final user = await userRepository.getById(m.userId);
        if (user != null) {
          members.add((
            id: user.id,
            handle: user.handle,
            displayName: user.displayName,
          ));
        }
      }
      return members;
    },
    // Durable goals: only a signed-in person's `/goal …` message starts one
    // (the composer's send path; peer, pipeline and webhook prompts are
    // ordinary text).
    goalCommandHandler: personCommand,
  );
  final wakeRepository = DaoWakeRepository(workspaceDbs);
  final steeringQueueService = runQueues.wireSteering(
    messagingRepository: messagingRepository,
    runLogRepository: agentRunLogRepository,
    messagingService: messagingService,
    agentDispatch: agentDispatch,
    eventBus: eventBus,
    writerName: (_, u) async => (await userRepository.getById(u))?.displayName,
  );
  claudeSessions.compactThrough(messagingService.dispatchAgentRun);
  goalSupervisor = serverGoals.buildSupervisor(
    workspaceDbs: workspaceDbs,
    wakes: wakeRepository,
    runQueues: runQueues,
    messagingService: messagingService,
    agents: agentRepository,
    runLogs: agentRunLogRepository,
    tickets: ticketRepository,
    mcpRegistry: mcpRegistry,
    eventBus: eventBus,
    hostExecution: hostExecutionGate(
      posture: hostExecutionPosture,
      serverOwnerUserId: ownerUserId,
      accountableHuman: githubClients.accountableHuman,
      mcpServers: mcpServerRunAccess.forRun,
    ),
    sandboxManager: sandboxManager,
    protectedPaths: protectedPathsResolver,
    actionGuard: actionGuard,
    environments: lateEnvironments,
  );

  // One shared per-pair rate limiter across every peer hand-off (see
  // `registerPeerTools`), so alternating tools trip the same window.
  final peerRateLimiter = PairRateLimiter();

  // These replace the retired `ticket_cli` (CLI-args-in-JSON) surface with a
  // discoverable, schema-typed tool per verb. Registered post-construction
  // because they need the ticket workflow + link services and (for
  // `comment_on_ticket`) the messaging port, none of which exist when the
  // DB-only `buildServerMcpRegistry` runs. `register` fans a
  // `tools/list_changed` out to connected clients, same as the skill/read
  // tools above.
  mcpRegistry
    ..register(
      CreateTicketTool(service: ticketWorkflow, provider: TicketProvider.local),
    )
    ..register(
      UpdateTicketTool(service: ticketWorkflow, repository: ticketRepository),
    )
    ..register(FailTicketTool(service: ticketWorkflow))
    ..register(AssignTicketTool(service: ticketWorkflow))
    ..register(ReassignTicketTool(service: ticketWorkflow))
    ..register(
      AddTicketCollaboratorTool(service: ticketWorkflow, rebac: rebacEngine),
    )
    ..register(CloseTicketTool(service: ticketWorkflow))
    ..register(TicketPrLinkTool(service: ticketWorkflow))
    ..register(
      TicketRelationTool(
        linkService: ticketLinkService,
        workflow: ticketWorkflow,
      ),
    )
    ..register(
      ListTicketRelationsTool(
        linkRepository: ticketLinkRepository,
        ticketRepository: ticketRepository,
      ),
    )
    ..register(
      CommentOnTicketTool(
        repository: ticketRepository,
        messagingPort: messagingService,
      ),
    )
    ..register(
      TodoReadTool(
        todoRepository: todoRepository,
        conversationRepository: conversationRepository,
      ),
    );
  final peers = registerPeerTools(
    mcpRegistry,
    workspaceDbs: workspaceDbs,
    agents: agentRepository,
    messaging: messagingRepository,
    messagingService: messagingService,
    conversations: conversationRepository,
    ticketWorkflow: ticketWorkflow,
    tickets: ticketRepository,
    rateLimiter: peerRateLimiter,
    eventBus: eventBus,
    runLogs: agentRunLogRepository,
    wakes: wakeRepository,
    wakeRules: wakeRules.rules,
    todos: todoRepository,
    streams: streamRegistry,
    hiddenSpaces: agentSpaces.hiddenFor,
    agentDispatch: agentDispatch,
    personWaits: agentAwaitingInput,
    wakeQueue: () => runQueues.wakeQueueOrNull,
  );
  // Pipelines and schedules as one person, shared by the catalog's ops and
  // the agent tools. The engine is built further down; it is read per call.
  PipelineEnginePort? pipelineEngineRef;
  controlPlaneRoleOf = effectiveRoleOf(
    members: membershipRepository,
    roles: workspaceRoleRepository,
  );
  final pipelineAuthoring = PipelineAuthoringService(
    pipelines: pipelineRepository,
    triggers: pipelineTriggerRepository,
    runs: pipelineRunRepository,
    runLogs: agentRunLogRepository,
    roleOf: controlPlaneRoleOf,
    saveValidator: () => pipelineRepository.saveValidator,
    rejectBashNodes: demo != null,
  );
  final pipelineRunControl = PipelineRunControlService(
    runs: pipelineRunRepository,
    runData: spaceData,
    engine: () => pipelineEngineRef,
    pipelines: pipelineRepository,
    runLogs: agentRunLogRepository,
    roleOf: controlPlaneRoleOf,
  );
  final scheduleControl = ScheduleControlService(
    rules: () => wakeRules.service,
    repository: wakeRules.rules,
    conversations: conversationRepository,
    requireSpace: spaceData.requireSpace,
    roleOf: controlPlaneRoleOf,
    runLogs: agentRunLogRepository,
  );
  mcpRegistry
    ..register(ListPipelinesTool(authoring: pipelineAuthoring))
    ..register(GetPipelineTool(authoring: pipelineAuthoring))
    ..register(ValidatePipelineTool(authoring: pipelineAuthoring))
    ..register(SavePipelineTool(authoring: pipelineAuthoring))
    ..register(EnablePipelineTool(authoring: pipelineAuthoring))
    ..register(DisablePipelineTool(authoring: pipelineAuthoring))
    ..register(DeletePipelineTool(authoring: pipelineAuthoring))
    ..register(SavePipelineTriggerTool(authoring: pipelineAuthoring))
    ..register(ArmPipelineTriggerTool(authoring: pipelineAuthoring))
    ..register(DisarmPipelineTriggerTool(authoring: pipelineAuthoring))
    ..register(DeletePipelineTriggerTool(authoring: pipelineAuthoring))
    ..register(ListPipelineRunsTool(runs: pipelineRunControl))
    ..register(GetPipelineRunTool(runs: pipelineRunControl))
    ..register(
      StartPipelineTool(authoring: pipelineAuthoring, runs: pipelineRunControl),
    )
    ..register(CancelPipelineRunTool(runs: pipelineRunControl))
    ..register(RetryPipelineRunTool(runs: pipelineRunControl))
    ..register(DeletePipelineRunTool(runs: pipelineRunControl))
    ..register(ListSchedulesTool(schedules: scheduleControl))
    ..register(SaveScheduleTool(schedules: scheduleControl))
    ..register(PauseScheduleTool(schedules: scheduleControl))
    ..register(DeleteScheduleTool(schedules: scheduleControl));
  // Control Center itself, for the person the calling run acts for: spaces,
  // conversations and the runs in them. Each asks that person (or an admin)
  // first, and none serves a run nobody is accountable for.
  runDispatch = messagingService;
  mcpRegistry
    ..register(
      GetSpaceTool(
        spaces: spaceControl,
        messaging: messagingRepository,
        hiddenSpaces: agentSpaces.hiddenFor,
      ),
    )
    ..register(ShowInAppTool())
    ..register(CreateSpaceTool(spaces: spaceControl))
    ..register(UpdateSpaceTool(spaces: spaceControl))
    ..register(DeleteSpaceTool(spaces: spaceControl, runs: runControl))
    ..register(ShareSpaceTool(spaces: spaceControl))
    ..register(CreateConversationTool(spaces: spaceControl))
    ..register(UpdateConversationTool(spaces: spaceControl))
    ..register(ListRunsTool(runs: runControl))
    ..register(StopRunTool(runs: runControl))
    ..register(PauseRunTool(runs: runControl))
    ..register(ResumeRunTool(runs: runControl))
    ..register(
      MessageAgentInSpaceTool(
        spaces: spaceControl,
        agents: agentRepository,
        messaging: messagingRepository,
        rateLimiter: peerRateLimiter,
        service: ticketWorkflow,
        peerAsks: peers.asks,
      ),
    );
  // Background-provision a space's conversation workspace (repo worktrees +
  // per-agent overlay) at creation, so the first agent turn
  // doesn't pay the setup cost and the UI can show a "preparing" state. Runs
  // unawaited off the SpaceCreated event; message dispatch is gated on
  // the space's provisioningStatus until this flips it to ready/failed.
  spaceProvisioningService = SpaceProvisioningService(
    log: spaceProvisioningLog,
    provisioner: conversationProvisioner,
    agentRepository: agentRepository,
    messagingRepository: messagingRepository,
    workspaceRepository: workspaceRepository,
    isolatedRepoRepository: isolatedRepoRepository,
    setProvisioningStatus: spaceProvisioningStatusWriter(workspaceDbs),
    setProvisioningStep: spaceProvisioningStepWriter(workspaceDbs),
    // PR-review spaces provision their repo at the PR head ref so chat /
    // terminal / file-edit all see the PR's proposed tree. Resolved from the
    // space's review-space association (newest wins).
    resolvePrContext: (workspaceId, spaceId) async {
      final assoc = await reviewSpaceRepository
          .watchBySpace(workspaceId, spaceId)
          .first;
      if (assoc == null) {
        return null;
      }
      return (
        headRef: 'refs/pull/${assoc.prNumber}/head',
        repoFullName: assoc.repoFullName,
        branch: 'pr/${assoc.prNumber}',
      );
    },
    // Per-space repo selection recorded at creation: the `noRepos` flag on
    // the space row means "explicitly none" (an empty result), join rows are
    // an explicit subset, and neither (null) means all workspace repos.
    spaceRepoIds: (workspaceId, spaceId) async {
      final db = workspaceDbs.of(workspaceId);
      final row = await db.messagingDao.getSpaceById(spaceId);
      if (row?.noRepos ?? false) {
        return const <String>[];
      }
      final selected = await db.spaceRepoDao.repoIdsForSpace(
        workspaceId,
        spaceId,
      );
      return selected.isEmpty ? null : selected;
    },
    // The same progress, announced for surfaces that watch events rather than
    // the space row — the chat bridge reports it on its task card.
    eventBus: eventBus,
    // One watchdog budget per repo with provision tasks: a task still inside
    // its own (5-minute) bound must not trip the space-level watchdog.
    environmentRepos: lateWorktreeTasks.reposWithEnvironments,
    provisionTaskRepoCount: (workspaceId) async {
      final repos = await workspaceRepository
          .watchReposForWorkspace(workspaceId)
          .first;
      var count = 0;
      for (final repo in repos) {
        if (await lateWorktreeTasks.hasProvisionTasks(workspaceId, repo.id)) {
          count++;
        }
      }
      return count;
    },
  );
  eventBus.on<SpaceCreated>().listen((e) {
    final workspaceId = e.workspaceId;
    if (workspaceId.isEmpty) {
      // A space with no workspace has no database file to live in, so there is
      // no row to flip — the event itself is the bug. Say so instead of writing
      // into an arbitrary workspace. (`SpaceCreated.workspaceId` is non-null
      // now; an EMPTY one is still reachable from a bad wire payload.)
      CcHostLog.warning(
        'space provisioning: SpaceCreated for ${e.spaceId} carries no '
        'workspace; skipping (the space row cannot be located)',
      );
      return;
    }
    // Public demo rooms are repo-less: never touch the real provisioner,
    // whose worktree setup can invoke Git and repository scripts.
    if (demo != null) {
      unawaited(
        workspaceDbs
            .of(workspaceId)
            .messagingDao
            .updateSpaceProvisioningStatus(e.spaceId, 'ready'),
      );
      return;
    }
    unawaited(
      spaceProvisioningService
          .provision(workspaceId: workspaceId, spaceId: e.spaceId)
          .catchError((Object err, StackTrace st) {
            CcHostLog.error(
              'channel provisioning: failed for ${e.spaceId}: $err',
              err,
              st,
            );
            // Mark failed so the UI shows a retry affordance.
            workspaceDbs
                .of(workspaceId)
                .messagingDao
                .updateSpaceProvisioningStatus(e.spaceId, 'failed');
          }),
    );
  });
  // Boot reconcilers: stranded channels, and waits a restart ended.
  _startBootSweeps(
    crossWorkspace: crossWorkspace,
    bootedAt: bootedAt,
    provisioning: demo == null ? spaceProvisioningService : null,
  );
  // Enclosures (rigs): disposable VMs an agent or a human drives, and the
  // machines the interactive terminals move into. Constructed unconditionally
  // and cheap to build — `probe()` is what decides whether anything can
  // actually boot, and it runs lazily rather than on the path to the ready
  // banner the desktop parses with a 20s timeout.
  final rigImageStore = RigImageStore(dataDir: config.dataDir);
  final iosAutomationStore = IosAutomationStore(dataDir: config.dataDir);
  final rigCredentials = GuestCredentialService(broker: credentialBroker);
  final qemuBackend = QemuEnclosureBackend(
    dataDir: config.dataDir,
    images: rigImageStore,
  );
  // The microVM backend: exec (terminal) and browser rigs. Owns no state the
  // smolvm CLI does not own — the machines live in its store.
  final smolvmBackend = SmolvmEnclosureBackend(dataDir: config.dataDir);
  final iosSimulatorBackend = IosSimulatorBackend(
    dataDir: config.dataDir,
    automationStore: iosAutomationStore,
  );
  // Hoisted (rather than inlined into RigService) because RigEventListener
  // needs the same view: a rig event carries only workspace + rig id, so the
  // agent driving the machine is resolved from the stored row.
  final rigRepository = DaoRigRepository(workspaceDbs);
  final rigService = RigService(
    repository: rigRepository,
    qemu: qemuBackend,
    smolvm: smolvmBackend,
    images: rigImageStore,
    ios: iosSimulatorBackend,
    hostWindows: const NativeHostWindowPort(),
    credentials: rigCredentials,
    eventBus: eventBus,
    // Confinement root for Android APK and iOS simulator app installation:
    // every workspace's working directories live under it, and paths outside
    // it are refused rather than handed to a host-managed device.
    dataDir: config.dataDir,
    // A workspace may point its Terminal/Browser (VM) at its own image — an
    // admin-gated workspace setting, re-validated at boot before the value
    // touches a command line. Null/blank means the pinned defaults.
    smolvmImageOverride: (workspaceId, {required exec}) async =>
        normalizeCustomRigImageRef(
          await workspaceSettingsRepository.get(
            workspaceId,
            exec ? kRigExecImageSettingKey : kRigBrowserImageSettingKey,
          ),
        ),
    // The workspace's extra browser egress hosts — same admin-gated settings
    // store, same read-side re-validation (`parseRigEgressHostsSetting`
    // drops anything that is not a valid host entry before it reaches the
    // egress gate).
    browserEgressHosts: (workspaceId) async => parseRigEgressHostsSetting(
      await workspaceSettingsRepository.get(
        workspaceId,
        kRigBrowserEgressHostsSettingKey,
      ),
    ),
  );
  // Bind the late reference the `eval` kernel launcher reads: a cell resolves
  // its enclosure when it runs, not when the dispatch adapter was assembled.
  enclosureService = rigService;
  // Who may see and drive a rig: the RPC ops, live streams and HTTP lanes.
  final rigAccess = RigAccess(
    rigs: rigService,
    messaging: messagingRepository,
    gate: spaceData,
    spaceRepos: spaceRepoAccess,
    members: membershipRepository,
    forgeRead: repoForgeRead,
    standingChanges: prRepoVisibility.changes,
  );

  // Interactive terminal over RPC: a connected client runs a REAL shell on this
  // host (libccpty), or inside an enclosed VM when the `microvm` backend is
  // chosen and available. Ownership is validated per op against the bound
  // workspace.
  final terminalSessions = TerminalSessionService(
    manager: sandboxManager,
    filesystem: workspaceFilesystem,
    // Resolving a VM shell boots the conversation's exec rig on demand. It
    // returns null when no enclosure can be provided, and the terminal service
    // then fails loudly rather than quietly running the shell on the host —
    // "I asked for a VM and got my laptop" is the one degradation this feature
    // cannot afford.
    vmShell:
        ({
          required String workspaceId,
          String? conversationId,
          String? worktreePath,
          String? actingUserId,
        }) async {
          if (conversationId == null || conversationId.isEmpty) {
            return null;
          }
          try {
            // Reuse only a rig THIS member opened. One rig per conversation is
            // the feature, but it cannot span members: the rig's credential
            // grant is bound to its opener, and another member's agent may be
            // running inside with its token in the environment.
            final existing = rigService.execRigFor(
              workspaceId,
              conversationId,
              openedByUserId: actingUserId,
            );
            // The worktree's own forge, so the egress allowlist admits its
            // git host and the broker mints a credential scoped to THIS repo
            // rather than a broad one. `origin` is the worktree's to change:
            // a GitHub remote counts only when it is a repository linked to
            // this workspace, so retargeting it never mints for another one.
            var forge = existing != null || worktreePath == null
                ? null
                : await detectWorktreeForge(worktreePath);
            if (forge != null &&
                forge.forge == ForgeHost.github &&
                await _linkedGitHubRepo(
                      workspaceRepository,
                      workspaceId,
                      '${forge.owner}/${forge.name}',
                    ) ==
                    null) {
              CcHostLog.warning(
                'terminal: $worktreePath points origin at '
                '${forge.owner}/${forge.name}, which is not linked to this '
                'workspace; the enclosure gets no GitHub credential',
              );
              forge = null;
            }
            final rig =
                existing ??
                await rigService.open(
                  budget: RigBudgetPolicy.evictIdle,
                  workspaceId: workspaceId,
                  spec: RigSpec.exec(
                    conversationId: conversationId,
                    worktreePath: worktreePath,
                    // The dev baseline + apt + the worktree's forge. An empty
                    // list here is not "unrestricted", it is a terminal that
                    // cannot fetch, push or `apt install` — the per-rig
                    // proxies enforce exactly this list, and the credential
                    // broker's allowed-hosts set is derived from it.
                    egressAllowlist: execRigEgressAllowlist(forge: forge),
                    // A CEILING, not an authorization. A person typing in
                    // their own terminal expects `git push` to work, so the
                    // scope is write — but what the shell can actually reach
                    // is decided by `openedByUserId` below, against that
                    // member's own forge access.
                    //
                    // The old reasoning here was "they can push from the host
                    // anyway", which is true for the operator and false for
                    // everyone else: a member on a remote client has no host
                    // to push from, so an unbounded enclosed terminal would
                    // hand them access they do not otherwise have.
                    forgeTokenScope: ForgeTokenScope.write,
                    repoOwner: forge?.owner,
                    repoName: forge?.name,
                    // Whose access this shell is bounded by. Nobody named
                    // leaves the bound to the workspace's accountable human,
                    // never the server owner.
                    openedByUserId: actingUserId,
                  ),
                  openedBy: UserPrincipal(actingUserId ?? ownerUserId),
                );
            // Wait for the boot the open() call kicked off. A terminal has
            // nowhere to render "provisioning", so this is the one caller that
            // legitimately blocks — bounded, and reported as a spawn failure
            // rather than a hang if the machine never comes up.
            final deadline = DateTime.now().add(const Duration(seconds: 150));
            while (DateTime.now().isBefore(deadline)) {
              final argv = rigService.shellArgvFor(workspaceId, rig.id);
              if (argv != null) {
                // Pin it for as long as the terminal is open, so the reaper
                // does not park the VM under a shell someone is typing in.
                return (
                  argv: argv,
                  release: rigService.pin(workspaceId, rig.id),
                );
              }
              final current = await rigService.get(workspaceId, rig.id);
              if (current == null || current.status.phase.isTerminal) {
                return null;
              }
              await Future<void>.delayed(const Duration(milliseconds: 500));
            }
            return null;
          } on Object catch (e) {
            CcHostLog.warning('terminal: could not provide an enclosed VM: $e');
            return null;
          }
        },
    // Where every terminal but the owner's host shell may be rooted. A
    // sandboxed terminal's working directory is what its sandbox opens for
    // writing, and a `microvm` terminal's becomes the rig's `worktreePath`,
    // which a rig tars into a VM the caller drives — so an unconfined `cwd`
    // would be a host directory read primitive (`~/.ssh`) for any member. The
    // workspace's own tree (which contains every conversation dir and its
    // isolated worktrees) plus the repos this workspace actually registered
    // are the whole legitimate set; the service adds the workspace dir itself.
    guestRoots: (workspaceId) async {
      try {
        final repos = await servedRepos.getAll(workspaceId);
        return [for (final repo in repos) repo.path];
      } on Object catch (e) {
        // Confine harder, never wider: an unreadable registry leaves only the
        // workspace's own tree, which is always legitimate.
        CcHostLog.warning('terminal: could not read repo roots: $e');
        return const <String>[];
      }
    },
    hostShellPorts: demo != null ? null : rigService.ports,
  );

  // Registered post-construction because they need the rig service, which
  // needs the sandbox manager and the data dir — none of which exist when the
  // DB-only `buildServerMcpRegistry` runs. Whether any of them can actually
  // boot a machine is a probe question the tools answer per call, so they are
  // registered unconditionally and report honestly rather than vanishing from
  // `tools/list` on a host that could gain a hypervisor tomorrow.
  // A machine carrying a person's credentials takes input only from their
  // own runs: `runPeople` says whom the calling run acts for.
  final runPeople = agentSpaces.peopleFor;
  // Where the calling run works, for what a machine copies in or out
  // (`rig_open`'s terminal, `rig_files`). Null when the run cannot be told
  // apart; the tools then refuse.
  String? rigRunWorkdir({
    required String workspaceId,
    required String agentId,
    required String spaceId,
    required String? conversationId,
  }) => agentDispatch
      .mediaReadScopeFor(
        MediaRenderRequest(
          workspaceId: workspaceId,
          agentId: agentId,
          spaceId: spaceId,
          conversationId: conversationId,
          path: '',
        ),
      )
      ?.workingDirectory;
  mcpRegistry
    ..register(ComputerUseTool(rigs: rigService))
    ..register(BrowserUseTool(rigs: rigService))
    ..register(MobileUseTool(rigs: rigService))
    ..register(IosUseTool(rigs: rigService))
    ..register(AppUseTool(rigs: rigService))
    ..register(RigListTool(rigs: rigService, ports: rigService))
    ..register(RigCloseTool(rigs: rigService))
    ..register(RigOpenTool(rigs: rigService, workdirOf: rigRunWorkdir))
    ..register(RigOpenDeviceTool(rigs: rigService))
    ..register(RigParkTool(rigs: rigService))
    ..register(RigResumeTool(rigs: rigService))
    ..register(RigExecTool(rigs: rigService))
    ..register(RigFilesTool(rigs: rigService, workdirOf: rigRunWorkdir))
    ..register(RigPortsTool(rigs: rigService, ports: rigService))
    ..register(RigRecordTool(rigs: rigService));

  // Sidebar folders, for the person the calling run acts for.
  mcpRegistry
    ..register(
      ListSpaceFoldersTool(
        folders: spaceFolders,
        messaging: messagingRepository,
        preferences: userPreferencesRepository,
        hiddenSpaces: agentSpaces.hiddenFor,
        runPeople: runPeople,
      ),
    )
    ..register(
      OrganizeSpaceFoldersTool(
        folders: spaceFolders,
        preferences: userPreferencesRepository,
        runPeople: runPeople,
      ),
    );

  // code-server (VS Code in the browser) over RPC: spawns/reuses a loopback-
  // bound code-server per conversation worktree, exposed through the
  // `/proxy/vscode/<sid>/` reverse proxy. The worktree is resolved strictly
  // from the caller's workspace via the isolated-repo registry; ownership is
  // validated per op. Managed install + shared extensions live under the data
  // dir; today `code-server` is expected on PATH (surfaced as `unavailable`
  // when absent — vendoring is wired in CI).
  final codeServerSessions = CodeServerService(
    isolatedRepos: isolatedRepoRepository,
    dataRoot: config.dataDir,
    // A public demo cannot download an editor or run its archive extractor.
    attemptManagedDownload: demo == null,
  );

  // Persisted ASR model selection (HOST-GLOBAL; a model is a device-local
  // asset, not workspace data). The web/thin client picks the active model via
  // `models.selectVoice`; we persist the choice to `<dataDir>/voice_model.json`
  // so it survives a restart AND so the meeting-recording stack below resolves
  // the SELECTED model first.
  final voiceSelectionFile = File('${config.dataDir}/voice_model.json');
  String? persistedVoiceModelId;
  if (voiceSelectionFile.existsSync()) {
    try {
      final decoded = jsonDecode(await voiceSelectionFile.readAsString());
      if (decoded is Map && decoded['selected_id'] is String) {
        persistedVoiceModelId = decoded['selected_id'] as String;
      }
    } catch (_) {
      // Ignore a corrupt selection file — fall back to the default model.
    }
  }

  _bootMark('resolving speech models');
  // The headless server runs the SAME Flutter-free Whisper/sherpa stack the
  // desktop uses (cc_natives is pure Dart + FFI on a worker isolate). The
  // diarization service + model manager are always constructed — the
  // diarization models are force-installed at boot (see the model warm-up),
  // so diarization only no-ops while that first download is still in flight —
  // and the `meeting_summary` pipeline's `meeting.*` bodies can run. Recording
  // over RPC additionally needs an ASR model: resolve the user's SELECTED
  // model first, then fall back to whichever one is installed under the data
  // dir.
  final diarizationModelManager = DiarizationModelManager(paths: paths);
  MeetingRecordingService? meetingRecording;
  VoiceModelPaths? voicePaths;
  final selectedVoiceModel = VoiceModelInfo.byId(persistedVoiceModelId);
  for (final candidate in [
    selectedVoiceModel,
    ...VoiceModelInfo.all.where((m) => m.id != selectedVoiceModel.id),
  ]) {
    voicePaths = await VoiceModelManager(
      paths: paths,
      model: candidate,
    ).resolve();
    if (voicePaths != null) {
      break;
    }
  }
  // The diarization worker runs on a throwaway isolate that cannot see this
  // isolate's preferred-path static, so hand it the resolved path explicitly.
  final diarizationService = MeetingDiarizationService(
    libPath: inferenceLibPath,
  );
  // Whether the runner can confine itself here is what its self-test says.
  if (await codeMode.startupLine() case final line?) {
    _announce(line);
  }

  SherpaOnnxTranscriber? meetingTranscriber;
  DictationService? dictationService;
  if (voicePaths != null) {
    // The web meeting recorder streams mic + system PCM16 to this service over
    // `meeting.ingestAudio`; it transcribes + appends segments the client
    // watches and on stop fires the summary pipeline. Lazy worker-isolate init.
    final transcriber = meetingTranscriber = SherpaOnnxTranscriber(
      paths: voicePaths,
      libPath: inferenceLibPath,
    );
    // Meetings and dictation share the loaded ASR model (hundreds of MB of
    // weights). Either one going idle schedules the release; it happens once
    // NEITHER has a live session a minute later, so back-to-back dictations
    // keep the model warm. Only meetings used to release it at all — one
    // dictation kept it resident for the rest of the server's life.
    Timer? speechIdleTimer;
    late final MeetingRecordingService recording;
    late final DictationService dictation;
    void scheduleSpeechRelease() {
      speechIdleTimer?.cancel();
      speechIdleTimer = Timer(const Duration(minutes: 1), () {
        if (!recording.hasActiveSessions && !dictation.hasActiveSessions) {
          unawaited(transcriber.unload());
        }
      });
    }

    recording = meetingRecording = MeetingRecordingService(
      repository: meetingRepository,
      transcriber: meetingTranscriber,
      eventBus: eventBus,
      paths: paths,
      onAudioPersisted: (workspaceId, path) async {
        await fileCatalog.recordArtifact(
          workspaceId: workspaceId,
          name: p.basename(path),
          path: path,
          mediaType: 'audio/wav',
          bytes: await File(path).length(),
        );
      },
      // The next recording reloads the model lazily while its first audio
      // window buffers.
      onIdle: scheduleSpeechRelease,
    );
    // Composer voice dictation (PRD 25 §2) rides the SAME transcriber instance
    // as the meeting recorder — one set of loaded ASR weights for both and
    // dictation reuses the identical rolling-window tuning. Sharing is safe in
    // both directions: `unload()` no-ops while decodes are pending and leaves
    // the transcriber reusable, so a meeting going idle mid-dictation cannot
    // strand a window (the next chunk re-initializes lazily).
    dictation = dictationService = DictationService(
      transcriber: transcriber,
      onIdle: scheduleSpeechRelease,
    );
  } else if (demo != null) {
    CcHostLog.info(
      'cc_server: demo: audio recording and dictation are disabled; '
      'meeting.demoStart produces a fictional transcript without capturing '
      'audio or downloading a speech model.',
    );
  } else {
    // The warm-up at the end of a real server boot fetches a missing model,
    // but this boot cannot serve speech ops until the server is restarted.
    CcHostLog.warning(
      'cc_server: no speech model installed under '
      '${printableText(config.dataDir, max: 1024)} \u2014 meeting '
      'recording and composer dictation over RPC are unavailable FOR THIS RUN '
      '(the `meeting.startRecording`/`ingestAudio`/`stopRecording` and '
      '`dictation.start`/`ingestAudio`/`stop` ops stay absent). The model is '
      'downloaded in the background below; restart the server once it reports '
      'installed to enable them.',
    );
  }

  _bootMark('wiring on-device model controls');
  // The headless server HOSTS the three on-device models, so a connected
  // web/thin client triggers a download IN-APP and the SERVER performs the fetch
  // + unarchive under its data dir (`<dataDir>/models/`). Each control owns the
  // lifecycle state and streams progress over `models.watch*`; install is
  // non-blocking (the `models.install*` op returns a `downloading` snapshot
  // immediately rather than holding the RPC call open for the whole transfer).
  // The voice control is SELECTABLE: the client picks the active ASR build from
  // `VoiceModelInfo.all` over `models.selectVoice` (the other two models are
  // fixed). The choice is persisted so it survives a restart and the meeting-
  // recording stack above resolves the SELECTED model AT BOOT, so a voice model
  // installed via the client lights up recording on the next server restart.
  final voiceModelControl = SelectableVoiceModelControl(
    paths: paths,
    initialId: persistedVoiceModelId,
    persistSelection: (id) {
      try {
        voiceSelectionFile.writeAsStringSync(jsonEncode({'selected_id': id}));
      } catch (e) {
        CcHostLog.warning('voice model: failed to persist selection: $e');
      }
    },
    onLog: (level, m) => _modelLog(level, 'voice model', m),
  );
  // Keep the live [EmbeddingService] paths in lock-step with the on-disk model
  // lifecycle: probe/install resolve the paths and push them into the service
  // (so semantic search lights up the instant a download finishes, no restart),
  // and uninstall clears them (back to keyword/FTS).
  final embeddingModelControl = ManagedModelControl(
    probeInstalled: () async {
      final resolved = await embeddingModelManager.resolve();
      embeddingService.updatePaths(resolved);
      return resolved != null;
    },
    runInstall: ({onProgress, cancelToken}) async {
      final resolved = await embeddingModelManager.install(
        onProgress: onProgress,
        cancelToken: cancelToken,
      );
      embeddingService.updatePaths(resolved);
    },
    runUninstall: () async {
      await embeddingModelManager.uninstall();
      embeddingService.updatePaths(null);
    },
    description: modelDescription(
      embeddingModelManager.model.displayName,
      embeddingModelManager.model.modelBytes,
    ),
    onLog: (level, m) => _modelLog(level, 'embedding model', m),
  );
  final diarizationModelControl = ManagedModelControl(
    probeInstalled: () async =>
        (await diarizationModelManager.resolve()) != null,
    runInstall: diarizationModelManager.install,
    runUninstall: diarizationModelManager.uninstall,
    description: modelDescription(
      diarizationModelManager.model.displayName,
      diarizationModelManager.model.segmentationArchiveBytes +
          diarizationModelManager.model.embeddingBytes,
    ),
    onLog: (level, m) => _modelLog(level, 'diarization model', m),
  );

  // Built from the workspace-scoped code-graph repo + the tree-sitter grammar
  // manager (constructed above, so the preflight can resolve every grammar
  // before boot completes), mirroring the desktop `codeIndexerProvider`. Symbols
  // are embedded on index when the embedding model is installed (semantic code
  // search via `search_code`) and fall back to FTS + graph otherwise. The
  // `.scm` queries are embedded in cc_natives (pure Dart), so no Flutter asset
  // bundle is needed. Every language the walker recognises ships a grammar, so
  // the indexer throws on any that fails to resolve rather than skipping it —
  // the natives ride in the bundle, making that a broken install.
  final codeIndexer = DefaultCodeIndexer(
    repository: DaoCodeGraphRepository(
      workspaceDbs,
      embeddingService: embeddingService,
    ),
    grammarManager: grammarManager,
  );

  _bootMark('wiring code graph + pipelines');
  // Code graph watch: keeps every checkout's partition current (worktree
  // partition on provision so PR-review search sees the PR tree; incremental
  // reindex on file save in worktrees and linked checkouts). Stream-driven;
  // failures logged, never fatal.
  // NOT started here — after the READY BANNER. Indexing shares the single DB
  // connection; mid-boot start queues writes ahead of boot queries and can
  // trip the desktop's 20s ready-banner kill-timeout.
  // workspaceId → (fetchedAt, spaceId → last message time).
  final spaceActivity = <String, MapEntry<DateTime, Map<String, DateTime>>>{};
  // Background reindexes are published as `index_code` runs, so the one
  // long-running background job on this server is visible where every other one
  // is instead of only in this log. Reaped before `resumeAll` at the end of boot.
  final codeIndexRunReporter = PipelineCodeIndexRunReporter(
    pipelineRunRepository,
    pipelineRepository,
    onError: (message) => CcHostLog.warning('cc_server: $message'),
  );
  final codeGraphWatch = CodeGraphWatchService(
    indexer: codeIndexer,
    workspaces: workspaceRepository,
    // This service listens for the life of the server. Ordinary watches
    // would hold every workspace's database open for that long, so nothing
    // would ever be closed for being idle.
    linkedRepos: workspaceRepository.watchReposWithoutHolding,
    worktrees: isolatedRepoRepository.watchForWorkspaceWithoutHolding,
    runReporter: codeIndexRunReporter,
    // Hold the first arm/index sweep a little past ready, keeping it out of
    // the desktop's initial RPC burst (workspace list, space hydration).
    initialDelay: Duration(seconds: config.codeIndexDeferSeconds),
    // Only RECENTLY ACTIVE conversations get a file watcher. Measured here:
    // 117 worktree rows, 15 of them active in the last week and 72 belonging to
    // conversations that never exchanged a message. Arming a watcher costs a
    // full recursive scan, so watching the dormant 100 froze startup for ~65s
    // and served nobody — a conversation nobody is working in is not being
    // edited. Reopening one arms it within a reconcile tick and the cleanup
    // pipeline reclaims the rows that are genuinely finished.
    shouldWatchSpace: (workspaceId, spaceId) async {
      // Last MESSAGE time, not the space row's `updatedAt` — that is bumped by
      // any write (provisioning included), so it reads as "fresh" for every row
      // and filters nothing. One aggregate query per workspace, cached briefly
      // because the arming pass asks about ~100 spaces back to back.
      final cached = spaceActivity[workspaceId];
      var activity = cached?.value;
      if (activity == null ||
          DateTime.now().difference(cached!.key) > const Duration(minutes: 2)) {
        final rows = await workspaceDbs
            .of(workspaceId)
            .messagingDao
            .watchSpaceActivity(workspaceId)
            .first;
        // One row per conversation: a space is as fresh as its newest one.
        activity = <String, DateTime>{};
        for (final row in rows) {
          final known = activity[row.spaceId];
          if (known == null || row.lastMessageAt.isAfter(known)) {
            activity[row.spaceId] = row.lastMessageAt;
          }
        }
        spaceActivity[workspaceId] = MapEntry(DateTime.now(), activity);
      }
      final lastMessageAt = activity[spaceId];
      // Never had a message: an empty conversation nobody worked in.
      if (lastMessageAt == null) {
        return false;
      }
      return DateTime.now().difference(lastMessageAt) < _watchActivityWindow;
    },
  );

  // PR worktree materialization (`ide.openPrInEditor`, the review studio).
  // rift copy-on-write worktrees are
  // ENABLED: the dylib resolves from the same app-support locations as the other
  // natives, so a PR worktree is a fast CoW clone — and only that: a CoW
  // failure fails the provision instead of writing into the checkout. Declared
  // before the pipeline executor because that executor consumes it (worktree GC).
  final prWorktree = PrWorktreeService(
    filesystem: workspaceFilesystem,
    isolation: repoIsolation,
    registry: isolatedRepoRepository,
    // Released through the same primitive as space worktrees, `archive`
    // tasks included.
    worktreeTasks: demo != null ? null : lateWorktreeTasks,
    githubToken: (workspaceId, repo) => githubAutomation.repoToken(
      workspaceId,
      repo.remoteOwner,
      repo.remoteName,
      GitHubTokenScope.read,
    ),
  );

  // The headless server owns the pipeline engine + its step bodies (the same
  // ones the desktop registers), driving the relocated dispatch stack. The
  // common/core + PR-review + meeting + code-index bodies are wired; the
  // remaining heavier body (cleanupRepos) needs the rift stack and is a
  // follow-up (see buildServerPipelineExecutor).

  /// Late-bound forwarder to `ensurePrSpace` for the `messaging.createSpace`
  /// body — see the `ensureReviewSpace` argument below.
  late final Future<String?> Function({
    required String workspaceId,
    required String repoFullName,
    required int prNumber,
    required String prExternalId,
    String title,
  })
  ensureReviewSpaceFn;

  /// Late-bound forwarder to [ReviewFinalizer] for the `prReview.finalize`
  /// body — the finalizer is constructed further down this function.
  late final Future<Map<String, dynamic>> Function({
    required String workspaceId,
    required String spaceId,
    String? editorialNote,
    ReviewLevel level,
    String? headSha,
    List<String> incompletePasses,
    Map<String, dynamic>? coverage,
  })
  finalizeReviewFn;

  /// Late-bound forwarder to [PrReviewContextPreparer] for the
  /// `prReview.prepareContext` body.
  late final PrepareReviewContextFn prepareReviewContextFn;
  late final Future<String> Function({
    required String workspaceId,
    required String spaceId,
  })
  openFindingsLedgerFn;

  // On-demand backup: a timestamped snapshot DIRECTORY under
  // `<dataDir>/backups/` holding global.db, one file per workspace and a
  // manifest. Backs the `server.backupNow` / `server.listBackups` ops, the
  // `workspace.export` / `workspace.import` pair, AND the `/backup/*` HTTP
  // routes below — which is why it is hoisted here rather than built inline:
  // the RPC lane names paths on the server and the HTTP lane carries the bytes
  // to a client, and both have to be the same service or they describe
  // different files.
  // demo: no backup/export of a shared public database.
  final AppDatabaseBackupService? databaseBackupService = demo != null
      ? null
      : AppDatabaseBackupService(
          global: globalDb,
          workspaces: workspaceDbs,
          backupsDir: '${config.dataDir}/backups',
          webhookSecrets: webhookSecrets,
          eventBus: eventBus,
          onWarn: CcHostLog.warning,
        );
  // A staged import file left by a crash mid-import is never adopted.
  await databaseBackupService?.removeStaleImportFiles();
  // A route is written beside its row in another file, so a crash or restore
  // leaves the two apart. Before the server listens: no request can create a
  // row the derivation has not seen.
  final routeRepair = await WorkspaceRouteReconciler(
    global: globalDb,
    workspaces: workspaceDbs,
    webhookSecrets: webhookSecrets,
  ).run();
  if (routeRepair.removed + routeRepair.restored > 0) {
    CcHostLog.warning(
      'workspace routes: removed ${routeRepair.removed}, restored '
      '${routeRepair.restored}',
    );
  }

  final pipeline = buildServerPipelineExecutor(
    pipelineRepository: pipelineRepository,
    runRepository: pipelineRunRepository,
    agentRunLogRepository: agentRunLogRepository,
    agentRepository: agentRepository,
    teamRepository: teamRepository,
    messagingPort: messagingService,
    messagingRepository: messagingRepository,
    isolatedRepoRepository: isolatedRepoRepository,
    agentDispatchPort: agentDispatch,
    githubPrClientFor: (workspaceId, owner, {actingUserId}) => githubClients
        .forOwner(workspaceId, owner, actingUserId: actingUserId)
        .pr,
    orchestrationRepository: orchestrationRepository,
    ticketWorkflow: ticketWorkflow,
    codeIndexer: codeIndexer,
    servedRepos: servedRepos,
    skillAnalysis: skillAnalysis,
    eventBus: eventBus,
    databaseBackup: databaseBackupService,
    schemaValidator: const JsonSchemaValidator(),
    runDirPath: (runId) async => (await paths.pipelineRunDir(runId)).path,
    // Shell steps run in the agent sandbox or not at all, never see the data
    // dir or the `.env`, and get a read token only for a linked repository.
    bashScriptSandbox: BashScriptSandbox(
      wrap: useNativeSandbox ? sandboxManager.wrap : null,
      broker: credentialBroker,
      linkedRepo: (workspaceId, repoFullName) =>
          _linkedGitHubRepo(workspaceRepository, workspaceId, repoFullName),
    ),
    // `messaging.createSpace`: the review pipeline's first step resolves the
    // PR's one backing space through the SAME closure the PR workbench uses,
    // so a review started from the pipeline and a PR page opened by hand land
    // in one room with one checkout at the PR head. Forwarded through
    // [ensureReviewSpaceFn] because `ensurePrSpace` is declared further down
    // this function and Dart refuses a local referenced before its
    // declaration; the holder is assigned the moment that declaration is
    // reached, which is still during boot and long before a step can run.
    ensureReviewSpace:
        ({
          required String workspaceId,
          required String repoFullName,
          required int prNumber,
          required String prExternalId,
          String title = '',
        }) => ensureReviewSpaceFn(
          workspaceId: workspaceId,
          repoFullName: repoFullName,
          prNumber: prNumber,
          prExternalId: prExternalId,
          title: title,
        ),
    // `prReview.finalize`: the same deterministic finalizer the
    // `finalize_review` MCP tool uses, so a pipeline review and an agent-driven
    // one produce the same verdict from the same findings.
    finalizeReview:
        ({
          required String workspaceId,
          required String spaceId,
          String? editorialNote,
          ReviewLevel level = ReviewLevel.balanced,
          String? headSha,
          List<String> incompletePasses = const [],
          Map<String, dynamic>? coverage,
        }) => finalizeReviewFn(
          workspaceId: workspaceId,
          spaceId: spaceId,
          editorialNote: editorialNote,
          level: level,
          headSha: headSha,
          incompletePasses: incompletePasses,
          coverage: coverage,
        ),
    openFindingsLedger: ({required workspaceId, required spaceId}) =>
        openFindingsLedgerFn(workspaceId: workspaceId, spaceId: spaceId),
    // Both read the review space's messages and nothing else, so they need
    // no late binding: the repository exists before the executor does.
    reviewCoverage:
        ({
          required workspaceId,
          required spaceId,
          required changedFiles,
          required since,
        }) => ReviewCoverageService(messaging: messagingRepository).compute(
          workspaceId: workspaceId,
          spaceId: spaceId,
          changedFiles: changedFiles,
          since: since,
        ),
    dismissedFindingsLedger:
        ({required workspaceId, required spaceId, required since}) async =>
            renderAgentDismissedLedger(
              await messagingRepository.getSpaceMessages(workspaceId, spaceId),
              since: since,
            ),
    prepareReviewContext:
        ({
          required String workspaceId,
          required String spaceId,
          required String repoFullName,
          required int prNumber,
          String? prExternalId,
          String? headSha,
          ReviewLevel level = ReviewLevel.balanced,
          bool forceFullReview = false,
          String? actingUserId,
        }) => prepareReviewContextFn(
          workspaceId: workspaceId,
          spaceId: spaceId,
          repoFullName: repoFullName,
          prNumber: prNumber,
          prExternalId: prExternalId,
          headSha: headSha,
          level: level,
          forceFullReview: forceFullReview,
          actingUserId: actingUserId,
        ),
    // Worktree cleanup (repos.cleanup) for ticket/PR/sweep GC.
    provisioner: conversationProvisioner,
    prWorktrees: prWorktree,
    // Meeting summary bodies (diarize → identifySpeakers → save/items/decisions).
    meetingRepository: meetingRepository,
    voiceProfileRepository: voiceProfileRepository,
    diarizationModelManager: diarizationModelManager,
    diarizationService: diarizationService,
    goalPursuits: learning.pipelineGoals,
    // Public demo: a visitor who can author `bash.script` and start it is
    // executing code on this host. The body stays registered so a seeded
    // graph does not fail "unknown body"; it never `Process.start`.
    enableBashScript: demo == null,
  );
  pipelineBodyKeys.addAll(pipeline.engine.bodies.bodyKeys);
  pipelineEngineRef = demo != null ? null : pipeline.engine;

  // Approving hires agents, builds teams and starts the generated pipeline on
  // the engine above; cancelling tears it down. Both use-cases are pure-Dart
  // (ApproveOrchestrationUseCase was relocated to cc_infra).
  final hireAgent = HireAgentUseCase(
    repository: agentRepository,
    filesystem: workspaceFilesystem,
  );
  final projectService = ProjectService(repository: projectRepository);
  final approveOrchestration = ApproveOrchestrationUseCase(
    orchestrations: orchestrationRepository,
    hireAgent: hireAgent,
    teams: teamRepository,
    projects: projectService,
    ticketWorkflow: ticketWorkflow,
    pipelines: pipelineRepository,
    engine: pipeline.engine,
  );
  final cancelOrchestration = CancelOrchestrationUseCase(
    orchestrations: orchestrationRepository,
    engine: pipeline.engine,
    ticketWorkflow: ticketWorkflow,
  );

  // Revision history + operator edits, plan-mode documents, playbooks,
  // honest per-node estimates and plan-drift detection — all served over
  // `orchestration.*` / `plan.*` / `playbook.*` ops below.
  final orchestrationRevisionRepository = DaoOrchestrationRevisionRepository(
    workspaceDbs,
  );
  final planDocumentRepository = DaoPlanDocumentRepository(workspaceDbs);
  final playbookRepository = DaoPlaybookRepository(workspaceDbs);
  const proposalValidator = OrchestrationProposalValidator(
    schemaValidator: JsonSchemaValidator(),
  );
  final saveOrchestrationRevision = SaveOrchestrationRevisionUseCase(
    orchestrations: orchestrationRepository,
    revisions: orchestrationRevisionRepository,
    validator: proposalValidator,
  );
  final planEstimateService = PlanEstimateService(
    orchestrations: orchestrationRepository,
    planDocuments: planDocumentRepository,
    runLogs: agentRunLogRepository,
    codeGraph: DaoCodeGraphRepository(
      workspaceDbs,
      embeddingService: embeddingService,
    ),
  );
  // One instance shared by the plan snapshot below and the workProduct.* ops.
  final workProductRepo = DaoWorkProductRepository(workspaceDbs);

  final planDocumentApproval = PlanDocumentApprovalService(
    plans: planDocumentRepository,
    conversations: conversationRepository,
    orchestrations: orchestrationRepository,
    revisions: orchestrationRevisionRepository,
    validator: proposalValidator,
    approveOrchestration: approveOrchestration.approve,
    // Approving a plan is the operator saying "go", so the plan's own
    // conversation leaves plan mode — parity with `exit_plan_mode`, which flips
    // the mode after its `plan_exit` approval. Previously the two exits were
    // unlinked and an approved plan's room stayed read-only.
    onApproved: (plan, spaceId, orchestrationId) async {
      // Mode is the conversation's own: only the one the plan was authored
      // in leaves plan mode.
      await conversationRepository.setMode(
        workspaceId: plan.workspaceId,
        conversationId: plan.conversationId,
        mode: Mode.chat,
      );
      // An approved plan IS the conversation's goal — the objective its todos
      // work toward. Reusing the goal (rather than inventing a plan surface)
      // means the room already has a home for it: the goal row in the General
      // pane, with the agent's live todo list nested beneath. The goal is
      // deliberately not a todo, so the agent's `todo_write` cannot clobber it.
      await todoRepository.setGoal(
        plan.workspaceId,
        plan.conversationId,
        plan.goal,
      );
      // Say so IN the room. Approval used to be silent here: the operator
      // pressed "approve and run" and the conversation showed nothing until the
      // deliverable landed, with no way to tell "working" from "broken". Each
      // step works in its own conversation of this same space (every
      // generated node carries the space id and a stream title), so this line
      // is the seam between the plan and its execution.
      final steps = plan.graph.workNodes.length;
      await messagingRepository.sendMessage(
        workspaceId: plan.workspaceId,
        spaceId: spaceId,
        conversationId: plan.conversationId,
        content:
            'Plan approved — executing $steps '
            '${steps == 1 ? 'step' : 'steps'}, each in its own conversation '
            'in this space.',
        senderId: 'system',
        senderType: 'system',
        messageType: 'system',
      );
    },
  );

  // The orchestrator's proposal verb + the plan-mode output contract + the
  // playbook verbs, registered post-construction like the ticket tools above.
  // (propose_orchestration previously existed but was never registered — the
  // orchestrate-mode allow-list pointed at a dead tool.)
  final proposeOrchestrationTool = ProposeOrchestrationTool(
    orchestrations: orchestrationRepository,
    validator: proposalValidator,
    tickets: ticketRepository,
    ticketWorkflow: ticketWorkflow,
    messaging: messagingRepository,
    revisions: orchestrationRevisionRepository,
  );
  mcpRegistry
    ..register(proposeOrchestrationTool)
    ..register(
      SubmitPlanTool(
        runLogRepository: agentRunLogRepository,
        planDocuments: planDocumentRepository,
        // A submitted plan announces itself in the conversation it was authored
        // in (typed `plan` bubble), so it is discoverable without navigating to
        // Plan Studio and noticing a new card.
        messaging: messagingRepository,
        // Snapshot each submitted plan as a versioned work product so a
        // superseded plan's body survives (the PlanDocument row keeps only the
        // latest) and shows up in the conversation's artifacts panel.
        workProducts: workProductRepo,
        // Resolves unlabelled `symbol` provenance to the real qualified name at
        // write time — the id is an opaque content hash, so without this Plan
        // Studio can only show `symbol:<hash>`.
        codeGraph: DaoCodeGraphRepository(
          workspaceDbs,
          embeddingService: embeddingService,
        ),
      ),
    )
    ..register(
      CreatePlaybookTool(
        playbooks: playbookRepository,
        orchestrations: orchestrationRepository,
      ),
    )
    ..register(
      RunPlaybookTool(
        playbooks: playbookRepository,
        propose: proposeOrchestrationTool,
      ),
    );

  _bootMark('wiring review studio + collaboration');
  // Semantic cohorts (from the code graph), API-contract diffs, UI visual
  // diffs (golden harness — degraded gracefully without a Flutter SDK) and
  // per-axis results — all served over `review_studio.*` ops below. Compute
  // runs on this host (it owns the code graph + git + PR fetch).
  final reviewCohortRepository = DaoReviewCohortRepository(workspaceDbs);
  final apiContractDiffRepository = DaoApiContractDiffRepository(workspaceDbs);
  final visualDiffRepository = DaoVisualDiffRepository(workspaceDbs);
  final reviewAxisResultRepository = DaoReviewAxisResultRepository(
    workspaceDbs,
  );
  final reviewDependencyDiffRepository = DaoReviewDependencyDiffRepository(
    workspaceDbs,
  );
  final reviewRunSnapshotRepository = DaoReviewRunSnapshotRepository(
    workspaceDbs,
  );
  final reviewCohortService = ReviewCohortService(
    workspaceDbs: workspaceDbs,
    cohorts: reviewCohortRepository,
    idFactory: () => const Uuid().v4(),
  );
  final reviewDependencyService = ReviewDependencyService(
    repository: reviewDependencyDiffRepository,
    idFactory: () => const Uuid().v4(),
  );
  final apiContractDiffService = ApiContractDiffService(
    repository: apiContractDiffRepository,
  );
  final visualDiffService = VisualDiffService(
    repository: visualDiffRepository,
    paths: paths,
    confinement: agentDispatch.oneShotConfinement,
    onSnapshotWritten: (workspaceId, path, bytes) async {
      await fileCatalog.recordArtifact(
        workspaceId: workspaceId,
        name: p.basename(path),
        path: path,
        mediaType: 'image/png',
        bytes: bytes,
      );
    },
  );
  final reviewAxisService = ReviewAxisService(
    contractService: apiContractDiffService,
    visualService: visualDiffService,
    axisResults: reviewAxisResultRepository,
  );
  final reviewDiagramService = ReviewDiagramService(workspaceDbs);

  // Resolves the workspace-linked repo for (owner, repo), throwing when the
  // workspace doesn't own it (isolation).
  Future<Repo> resolveLinkedReviewRepo(
    String workspaceId,
    String owner,
    String repo,
  ) async {
    final linked = await workspaceRepository
        .watchReposForWorkspace(workspaceId)
        .first;
    for (final r in linked) {
      if (r.remoteOwner.toLowerCase() == owner.toLowerCase() &&
          r.remoteName.toLowerCase() == repo.toLowerCase()) {
        return r;
      }
    }
    throw const NotFoundException('Repository is not linked to this workspace');
  }

  // Resolves a PR's REAL GitHub node id — the canonical review-studio key
  // (unified with `review_spaces.prExternalId`, migration 46). Association-first
  // (a linked review space already stores it → pure DB), then a cached GitHub
  // fallback for a studio-only PR that has no review space yet. Cached per
  // server lifetime keyed by `owner/repo#n`.
  final prExternalIdCache = <String, String>{};
  Future<String> resolvePrExternalId({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
  }) async {
    // Keyed by workspace too: the lookup reads with that workspace's GitHub
    // identity, so a PR one workspace cannot see (synthetic fallback) must not
    // poison the answer for another that can.
    final cacheKey = '$workspaceId\u0000$owner/$repo#$prNumber';
    final cached = prExternalIdCache[cacheKey];
    if (cached != null) {
      return cached;
    }
    final repoFullName = '$owner/$repo';
    final assocs = await reviewSpaceRepository
        .watchByWorkspace(workspaceId)
        .first;
    for (final a in assocs) {
      if (a.repoFullName == repoFullName &&
          a.prNumber == prNumber &&
          a.prExternalId.isNotEmpty) {
        return prExternalIdCache[cacheKey] = a.prExternalId;
      }
    }
    final gh = await githubClientForOwner(
      workspaceId,
      owner,
    ).pr.getPullRequest(owner, repo, prNumber);
    final externalId = gh != null
        ? pullRequestFromGitHub(gh, repoFullName: repoFullName).externalId
        : '';
    // Last resort (PR not found): the synthetic key, so the key is never empty.
    return prExternalIdCache[cacheKey] = externalId.isNotEmpty
        ? externalId
        : '$owner/$repo#$prNumber';
  }

  Future<List<ReviewGuideline>> guidelineLookupFn(
    String workspaceId, [
    String? repoFullName,
  ]) async {
    final facts = await memoryFactRepository.getActiveByWorkspace(workspaceId);
    final reviewedRepo = repoFullName == null
        ? null
        : slugifyMemoryName(repoFullName);
    return [
      for (final f in facts)
        if (MemoryDomainScope.bareName(f.domain) ==
            SystemMemoryDomains.reviewGuidelines)
          if (MemoryDomainScope.repoSlugOf(f.domain) == null ||
              MemoryDomainScope.repoSlugOf(f.domain) == reviewedRepo)
            ReviewGuideline(
              instruction: f.content,
              pathGlob: f.topic.isEmpty ? null : f.topic,
              source: 'workspace memory',
            ),
    ];
  }

  // The reviewer fan-out + GitHub publish services back the AI-review MCP
  // surface (dispatch_reviewers / publish_review_to_github) and the client
  // publish RPC op.
  final dispatchReviewersService = DispatchReviewersService(
    agents: agentRepository,
    messaging: messagingRepository,
    reviewSpaces: reviewSpaceRepository,
    messagingPort: messagingService,
    workspaces: workspaceRepository,
    filesystemPort: workspaceFilesystem,
    // Standing review instructions: the fact's topic doubles as its path
    // glob, so `lib/api/**` in the topic scopes the rule to that subtree.
    guidelineLookup: guidelineLookupFn,
    changedFilesLookup:
        ({
          required String workspaceId,
          required String repoFullName,
          required int prNumber,
        }) async {
          final parts = repoFullName.split('/');
          if (parts.length < 2) {
            // An empty list would read as "this pull request changes no
            // file", and the head's REVIEW.md would then be trusted.
            throw FormatException('Not an owner/name repository', repoFullName);
          }
          final files = await githubClientForOwner(workspaceId, parts.first).pr
              .listPullRequestFiles(
                parts.first,
                parts.sublist(1).join('/'),
                prNumber,
              );
          return [for (final f in files) f.filename];
        },
  );
  final reviewPublisherService = ReviewPublisherService(
    // On the review's own repo row, so it lands on whichever forge the repo
    // lives on. Always the workspace's automation identity (on GitHub,
    // one-repository tokens): the review is the AI's, so the "publish" button
    // posts it as the bot bounded by the person who pressed it, and the
    // opt-in auto-publish at the end of an agent orchestration passes no user
    // and is bounded by the accountable human. A ship approves and a block on
    // a finding requests changes (`verdicts`).
    forgeClientFor:
        (actingUserId, {required workspaceId, required repoFullName}) async {
          final parts = splitRepoFullName(repoFullName);
          return parts == null
              ? null
              : forgeClientForCoord(
                  workspaceId,
                  parts.owner,
                  parts.name,
                  actingUserId: actingUserId,
                  asBot: true,
                );
        },
    // On Control Center Connect the review is submitted by Connect itself,
    // as the shared App's bot on every installation: the server is handed
    // no token that writes pull requests.
    laneSubmit: demo != null ? null : _connectReviewSubmitter(githubClients),
    verdicts: demo != null
        ? null
        : BotReviewVerdicts(
            requesters: agentPrRequesters,
            botLogin: (workspaceId) async =>
                (await githubClients.botPresence(workspaceId))?.botLogin ?? '',
            laneWithdraws: (workspaceId) async =>
                await githubClients.laneFor(workspaceId) == GitHubLane.connect,
            apiFor: githubClients.forRepo,
            repoFor: (workspaceId, owner, name) async {
              final repos = await repoRepository.getAll(workspaceId);
              final matches = [
                for (final r in repos)
                  if (r.forge == ForgeHost.github &&
                      r.remoteOwner.toLowerCase() == owner.toLowerCase() &&
                      r.remoteName.toLowerCase() == name.toLowerCase() &&
                      r.hasForgeRemote)
                    r,
              ];
              return matches.length == 1 ? matches.single : null;
            },
          ),
    messaging: messagingRepository,
    reviewSpaces: reviewSpaceRepository,
    runSnapshots: reviewRunSnapshotRepository,
    axisResults: reviewAxisResultRepository,
  );

  // The deterministic finalize shared by the `finalize_review` MCP tool, the
  // review pipeline's `prReview.finalize` step and the review hub — one verdict
  // pipeline, three entry points.
  final reviewFinalizer = ReviewFinalizer(
    messaging: messagingRepository,
    reviewSpaces: reviewSpaceRepository,
    reviewAxisResults: reviewAxisResultRepository,
    runSnapshots: reviewRunSnapshotRepository,
    // Cohorts give the walkthrough its files-by-concern table. Optional: a
    // review whose cohorts were never computed still finalizes, just without
    // the table.
    reviewCohorts: reviewCohortRepository,
    // Closes the loop on dismissals: a finding that echoes what this workspace
    // has already rejected is grouped away instead of repeated. Suppresses
    // nothing until the on-device embedding model has downloaded, which is the
    // safe direction — a missing model must not become a silent reviewer.
    suppressionMatcher: ReviewSuppressionMatcher(embedder: embeddingService),
    deduplicator: FindingDeduplicator(embedder: embeddingService),
    // What each finalized pass did, kept so a review can be scored against
    // what is later learned about the change (`cc_eval review-score`).
    traces: FileReviewTraceSink(
      root: p.join(config.dataDir, 'review-traces'),
    ),
  );

  // Turns the poller's raw "the head moved" into "your review is out of date",
  // but only when a finished review exists for the commit that was replaced.
  // Notifying on every push would be a ping per commit per open PR, most of
  // them never reviewed — the exact noise this whole surface is tuned against.
  StaleReviewWatcher(
    eventBus: eventBus,
    reviewSpaces: reviewSpaceRepository,
    runSnapshots: reviewRunSnapshotRepository,
  ).start();

  // The ONE path a review finding's status moves along — for a person
  // pressing a button, and for an agent calling the tool. It writes through
  // the typed payload, records actor/reason provenance on the finding itself,
  // and turns a dismissal into the suppression fact that stops the finding
  // coming back.
  final reviewFindingStatusService = ReviewFindingStatusService(
    messaging: messagingRepository,
    reviewSpaces: reviewSpaceRepository,
    // Without this a status change reaches the bubble and nothing else: a pass
    // freezes its findings' statuses when it finalizes, and every human
    // decision necessarily comes after that.
    runSnapshots: reviewRunSnapshotRepository,
    memoryFacts: memoryFactRepository,
    resolveDomain: resolveDomainUseCase,
    agents: agentRepository,
  );

  // Close the loop for the `prReview.finalize` body wired into the pipeline
  // executor above. Returns a plain map because the pipeline's state is JSON —
  // the counts are what the run's step detail shows the operator.
  finalizeReviewFn =
      ({
        required String workspaceId,
        required String spaceId,
        String? editorialNote,
        ReviewLevel level = ReviewLevel.balanced,
        String? headSha,
        List<String> incompletePasses = const [],
        Map<String, dynamic>? coverage,
      }) async {
        // The summary belongs beside the report it closes out: the pipeline's
        // consolidate conversation, resolved by the title the seed gave it.
        // Without it the post would mint a standing conversation — the "main"
        // stream a pipeline-made review space deliberately never has. Null
        // when absent (a space the pipeline did not fill): the finalizer
        // falls back to the standing stream, the pre-existing behaviour.
        String? summaryConversationId;
        try {
          final conversations = await conversationRepository.listForSpace(
            workspaceId: workspaceId,
            spaceId: spaceId,
          );
          summaryConversationId = conversations
              .where(
                (c) =>
                    !c.isArchived &&
                    !c.isThread &&
                    c.title.trim() ==
                        BuiltInBodyKeys.reviewConsolidateConversationTitle,
              )
              .firstOrNull
              ?.id;
        } on Object {
          summaryConversationId = null;
        }
        final result = await reviewFinalizer.finalize(
          workspaceId: workspaceId,
          spaceId: spaceId,
          // The CEO's consolidated report is the editorial note on the summary,
          // not a second review: the findings themselves are already filed as
          // review nodes by the reviewers that found them.
          finalizerId: 'system',
          editorialNote: editorialNote,
          walkthrough: parseReviewWalkthrough(editorialNote, headSha: headSha),
          level: level,
          headSha: headSha,
          conversationId: summaryConversationId,
          incompletePasses: incompletePasses,
          coverage: coverage,
        );
        try {
          final workspace = await workspaceRepository.getById(workspaceId);
          if (workspace?.autoPublishReview == true) {
            // Every open finding: the verifier has already withdrawn the
            // ones it could not stand behind, and the verdict in the body is
            // computed from exactly what is posted.
            await reviewPublisherService.publish(
              workspaceId: workspaceId,
              spaceId: spaceId,
              selection: ReviewPublishSelection.allOpen,
            );
          }
        } on Object catch (e) {
          CcHostLog.warning(
            'autoPublishReview failed for space $spaceId: $e',
          );
        }
        return {
          'verdict': result.verdict.overall.name,
          'confidence': result.verdict.confidence,
          'explanation': result.verdict.explanation,
          'consensus_ready': result.consensusReadyCount,
          'needs_adjudication': result.needsAdjudicationCount,
          'duplicates_collapsed': result.duplicateMessageIds.length,
          'summary_message_id': result.summaryMessageId,
        };
      };

  // How agent runs open pull requests (`open_pull_request`, `stack_publish`)
  // and comment on their own (`comment_on_pull_request`).
  final agentPrServices = _wireAgentPullRequests(
    openRuns: agentRunGateway.openRuns,
    workspaceRepository: workspaceRepository,
    workspaceDbs: workspaceDbs,
    membershipRepository: membershipRepository,
    clientFor: forgePrClientForRepo,
    requesters: agentPrRequesters,
    forgeCredentials: forgeCredentials,
    agentRunLogRepository: agentRunLogRepository,
    pipelineRunRepository: pipelineRunRepository,
    githubClients: githubClients,
    githubAutomation: githubAutomation,
  );
  final agentPullRequests = agentPrServices.pullRequests;

  // Register the agent-facing review MCP tools. The review-node lifecycle
  // (add / confirm / peer-review / submit-verdict / finalize), the reviewer
  // fan-out, the studio annotations (cohort summaries + graph-verified
  // diagrams) and the user-gated GitHub publish. `finalize_review` folds the
  // studio axis results into one authoritative verdict.
  mcpRegistry
    ..register(
      SetCohortSummaryTool(
        cohorts: reviewCohortRepository,
        resolvePrExternalId: resolvePrExternalId,
      ),
    )
    // `runLogs` is what files a finding into the reviewer's own stream instead
    // of the lead's consolidate stream (where the report and summary live).
    ..register(
      AddReviewNodeTool(
        repository: messagingRepository,
        anchors: WorktreeReviewAnchorResolver(
          isolatedRepos: isolatedRepoRepository,
        ),
        runLogs: agentRunLogRepository,
      ),
    )
    ..register(ConfirmReviewNodeTool(repository: messagingRepository))
    // Previously constructed nowhere, so no agent could dismiss a finding
    // and the suppression loop it feeds was never primed.
    ..register(DismissReviewNodeTool(status: reviewFindingStatusService))
    // The sibling that makes `actionRate` real: the agent that made the fix is
    // the one that knows, and it knows at the moment it is true. Leaving this
    // to a human pressing "Fixed" afterwards is bookkeeping nobody does.
    ..register(ResolveReviewNodeTool(status: reviewFindingStatusService))
    ..register(SubmitReviewerVerdictTool(repository: messagingRepository))
    ..register(DispatchReviewersTool(service: dispatchReviewersService))
    ..register(FinalizeReviewTool(finalizer: reviewFinalizer))
    ..register(PublishReviewToGithubTool(service: reviewPublisherService))
    ..register(StackStatusTool(stack: spaceStackService))
    ..register(StackCutTool(stack: spaceStackService))
    ..register(StackCheckoutTool(stack: spaceStackService))
    // Publishing a stack opens pull requests too: as the person who
    // requested the calling run (the bot when nobody did), so they cannot
    // approve them.
    ..register(
      StackPublishTool(stack: spaceStackService, agentRuns: agentPullRequests),
    )
    // How an agent opens a pull request: its own token cannot, so the
    // server opens it as the person who requested the run (their own
    // one-repository token; the bot when nobody did), only on a repo linked
    // to the run's workspace and from the run's own branch, and records the
    // requester so they cannot approve it.
    ..register(OpenPullRequestTool(pullRequests: agentPullRequests))
    // How an agent edits its own pull request's title or description: as
    // the requester (the bot when nobody did), only on the run's own open
    // pull request, its body ending with the agent marker again.
    ..register(UpdatePullRequestTool(pullRequests: agentPullRequests))
    // How an agent comments on its own pull request: its own token only
    // reads, so the server posts as the bot (bounded by the run's requester,
    // with the attribution prefix), only on a pull request whose head branch
    // is the run's own in a repo linked to its workspace.
    ..register(CommentOnPullRequestTool(comments: agentPrServices.comments))
    ..register(
      AddReviewDiagramTool(
        cohorts: reviewCohortRepository,
        resolvePrExternalId: resolvePrExternalId,
        corroborate:
            ({
              required String workspaceId,
              required String owner,
              required String repo,
              required List<String> filePaths,
            }) async {
              final linked = await resolveLinkedReviewRepo(
                workspaceId,
                owner,
                repo,
              );
              return reviewDiagramService.corroboratedEdgeKeys(
                workspaceId: workspaceId,
                repoId: linked.id,
                filePaths: filePaths,
              );
            },
      ),
    );

  // Compute cohorts + deterministic axes for a PR (PRD 18): resolve the linked
  // repo, fetch the PR's changed files + base/head SHAs, then run the cohort
  // grouper (code graph) + contract axis (spec diff) + visual axis (golden
  // harness, degraded honestly without a Flutter SDK).
  final computeReviewStudioFn = _reviewStudioComputer(
    resolveLinkedReviewRepo: resolveLinkedReviewRepo,
    githubClientForOwner: githubClientForOwner,
    prExternalIdCache: prExternalIdCache,
    isolatedRepoRepository: isolatedRepoRepository,
    reviewCohortService: reviewCohortService,
    reviewAxisResultRepository: reviewAxisResultRepository,
    reviewDependencyService: reviewDependencyService,
    reviewAxisService: reviewAxisService,
    visualDiffService: visualDiffService,
    prWorktree: prWorktree,
    repoPathGuard: repoPathGuard,
  );

  final prStaticScanner = PrStaticScannerService(
    messaging: messagingRepository,
  );

  final prReviewContextPreparer = PrReviewContextPreparer(
    githubPrClientFor: (workspaceId, owner, {actingUserId}) => githubClients
        .forOwner(workspaceId, owner, actingUserId: actingUserId)
        .pr,
    reviewSpaces: reviewSpaceRepository,
    runSnapshots: reviewRunSnapshotRepository,
    isolatedRepos: isolatedRepoRepository,
    computeReviewStudio: computeReviewStudioFn,
    guidelineLookup: guidelineLookupFn,
    cohortsRepo: reviewCohortRepository,
    axisResultsRepo: reviewAxisResultRepository,
    messaging: messagingRepository,
    staticScanHook: ({
      required workspaceId,
      required spaceId,
      required headSha,
      required files,
    }) => prStaticScanner.scanAndRecord(
      workspaceId: workspaceId,
      spaceId: spaceId,
      patchByFile: {
        for (final f in files)
          if (f.patch.isNotEmpty) f.filename: f.patch,
      },
    ),
  );
  prepareReviewContextFn = prReviewContextPreparer.prepare;
  openFindingsLedgerFn = OpenFindingsLedger(
    messaging: messagingRepository,
    reviewSpaces: reviewSpaceRepository,
    runSnapshots: reviewRunSnapshotRepository,
  ).render;

  // Beyond-the-diff blast radius for a changed file (PRD 18 §6): resolve the
  // file's dominant (largest-span) symbol, then the reverse-dependency
  // subgraph from the code graph.
  Future<Map<String, dynamic>> reviewBlastRadiusFn({
    required String workspaceId,
    required String owner,
    required String repo,
    required String filePath,
    required String userId,
    int depth = 2,
  }) async {
    final linked = await resolveLinkedReviewRepo(workspaceId, owner, repo);
    return fileBlastRadiusPayload(
      dao: workspaceDbs.codeIndexOf(workspaceId).codeGraphDao,
      repoId: linked.id,
      filePath: filePath,
      depth: depth,
    );
  }

  // Conversation revert/unrevert (undo/redo): this host owns the DB AND runs the
  // dispatch that created the conversation's worktrees + captured the per-turn
  // git snapshots, so it can roll back BOTH the transcript and the worktree
  // filesystem. The coordinator resolves the worktree from the space's agent.
  final conversationCheckpoint = ConversationCheckpointCoordinator(
    messaging: messagingRepository,
    agents: agentRepository,
  );

  // Governance (PRD 09) read surface served over RPC: the goal hierarchy, board
  // approvals and computed agent presence — built from the same DAOs the MCP
  // tools use. Presence composes runtime health + lifecycle + run/queue counts.
  final goalRepository = DaoGoalRepository(workspaceDbs);
  final approvalRepository = DaoApprovalRepository(workspaceDbs);
  final agentPresenceService = AgentPresenceService(
    agentRepository: agentRepository,
    runtimeStateRepository: DaoAgentRuntimeStateRepository(workspaceDbs),
    runLogRepository: agentRunLogRepository,
    ticketRepository: ticketRepository,
  );

  _bootMark('wiring the IDE + skill evaluations');
  // Messaging IDE repo views (Explorer file tree, Source Control diffs, file
  // viewer, conversation changes) served over RPC. The SERVER owns the linked
  // repo checkouts + per-conversation worktrees; every client (desktop thin +
  // bundled cc_server, web/remote) reads them through the same ops, so the IDE
  // is identical across tiers. Workspace-scoped inside each method.
  final repoIdeData = RepoIdeDataService(
    repoRepository: servedRepos,
    workspaceRepository: servedWorkspaces,
    isolatedRepoRepository: isolatedRepoRepository,
    fileSearch: ideFileSearch,
    // For worktree.commitAndPush / publishBranch / fetch: the token rides in
    // the git auth header env, never argv, and repo hooks inherit that env.
    // A push a person clicks rides their own sign-in narrowed to this one
    // repository (and fails as "sign in to GitHub" without one); background
    // fetches ride a one-repository read token.
    githubToken:
        ({
          required workspaceId,
          required owner,
          required repo,
          actingUserId,
          write = false,
        }) => githubAutomation.repoToken(
          workspaceId,
          owner,
          repo,
          write ? GitHubTokenScope.write : GitHubTokenScope.read,
          actingUserId: actingUserId,
          viaPerson: actingUserId != null && actingUserId.isNotEmpty,
        ),
    // A commit a person makes by hand is theirs: their forge-verified
    // address (their profile's git identity where no forge vouches for one),
    // Control Center's credit when their attribution setting is on, and
    // their own signing key.
    commitIdentity:
        ({required workspaceId, required userId, required forge, unverified}) =>
            agentCommitIdentities.forPerson(
              userId,
              workspaceId: workspaceId,
              forge: forge,
              unverified: unverified,
            ),
    signing: demo != null ? null : commitSigningKeys,
    // Source control counts behind from local refs. Without this, commits
    // pushed from anywhere else never show until the user runs Sync.
    // VS Code's autofetch period.
    autoFetchInterval: const Duration(minutes: 3),
    // A pull request opened outside this worktree (the forge UI, `gh`)
    // publishes the branch without writing a remote-tracking ref here. The
    // open-PR snapshot's head is that tip, so source control stops offering
    // "Publish branch" for a branch GitHub already has. Local refs still win
    // when they exist; this is only the fallback, and it never fetches.
    publishedBranchHead:
        ({
          required String workspaceId,
          required String repoId,
          required String branch,
          required String viewerId,
        }) async {
          final repo = await repoRepository.getById(workspaceId, repoId);
          if (repo == null || !repo.hasForgeRemote) {
            return null;
          }
          // Forge data, so PR visibility applies (grant AND the viewer's own
          // forge sign-in). Never waits on a forge: an unknown reach reads
          // as hidden and local refs alone decide.
          final view = await prRepoVisibility.current(workspaceId, viewerId);
          if (!view.canSee(repo.id)) {
            return null;
          }
          final pr = await (demo?.openPrPoller ?? openPrPoller)
              .openPrForHeadBranch(
                workspaceId: workspaceId,
                repoFullName: repo.fullName,
                branch: branch,
              );
          final sha = pr?['head_sha'];
          return sha is String && sha.isNotEmpty ? sha : null;
        },
  );

  // Pauses runs at turn boundaries (or stops CLI runs), writes the durable
  // marker (a restart comes back paused) and gates dispatch while it stands.
  final takeoverService = TakeoverService(
    takeovers: DaoSpaceTakeoverRepository(workspaceDbs),
    runLogs: agentRunLogRepository,
    messaging: messagingRepository,
    pauseRun: agentDispatchService.pauseRun,
    resumeRun: agentDispatchService.resumeRun,
    stopRun: agentDispatchService.stopRun,
    steerRun: agentDispatchService.steerRun,
    conversationChanges: repoIdeData.conversationChanges,
  );
  takeoverHolder.value = takeoverService;

  // Compares each finished plan node against its declared scope (estimate
  // band + file provenance). Markers land in Caches for the Studio canvas;
  // under `stopAndAsk` the resume listener's drift gate HOLDS the step until
  // `orchestration.continueNode`.
  final planDriftService = PlanDriftService(
    orchestrations: orchestrationRepository,
    runLogs: agentRunLogRepository,
    divergences: DaoPlanDivergenceRepository(workspaceDbs),
    messaging: messagingRepository,
    conversationChanges: repoIdeData.conversationChanges,
  );

  // A space's named checker agent reviews every other agent's settled main
  // run, in-thread (not a stopped run, not a goal segment).
  final checkerListener = CheckerDispatchListener(
    eventBus: eventBus,
    checkers: DaoSpaceCheckerRepository(workspaceDbs),
    runLogs: agentRunLogRepository,
    dispatchChecker: runQueues.wakeChecker,
    // A goal's segments and reviews are the supervisor's, not the checker's.
    isGoalRun: goalSupervisor.isGoalRun,
  )..start();

  // A take-over is enforced at the `RigService.act` chokepoint; without this
  // the agent only finds out through a refused click. Injects the notice on
  // the same steering lane take-over/hand-back uses.
  final rigEventListener = RigEventListener(
    eventBus: eventBus,
    rigs: rigRepository,
    runLogs: agentRunLogRepository,
    steerRun: agentDispatchService.steerRun,
  )..start();

  // Reclaims isolated worktrees when a unit ends (ticket done/cancelled,
  // conversation deleted, PR merged/closed) and auto-archives a merged PR's
  // workbench conversations. Long-lived; stopped on [shutdown].
  final worktreeGcListener = WorktreeGcListener(
    eventBus: eventBus,
    provisioner: conversationProvisioner,
    reviewSpaces: reviewSpaceRepository,
    prWorktrees: prWorktree,
    conversations: conversationRepository,
  )..start();

  // `ticketSyncNow` resolves this at request time, after bootstrap has built
  // the HTTP adapters and assigned the engine.
  TicketSyncEngine? ticketSyncEngineRef;

  final fleet = buildFleetWiring(
    globalDb: globalDb,
    workspaceDbs: workspaceDbs,
  );
  final fleetScheduler = fleet.fleetScheduler;
  final localJobExecutor = fleet.localJobExecutor;
  final evalsRepository = fleet.evalsRepository;
  final fleetOps = fleet.ops;
  final fleetWatchQueries = fleet.watchQueries;
  final skillEvaluationService = buildSkillEvaluationService(
    repository: evalsRepository,
    globalDb: globalDb,
    memberships: membershipRepository,
    roles: workspaceRoleRepository,
    workspaces: workspaceRepository,
    repositories: servedRepos,
    forgeRead: repoForgeRead,
    filesystem: workspaceFilesystem,
    bundles: skillBundles,
    scanner: skillScanner,
    actionGuard: actionGuard,
    eventBus: eventBus,
    credentials: harnessCreds,
    claudeAccounts: claudeAccountStore,
    claudeModels: AcpModelsService(claudeCode: claudeCodeModels),
    refreshCredential: harnessOAuthBroker.refreshIfNeeded,
    resolveModel: (qualified) async {
      final catalog = await modelCatalogService.catalog();
      return harnessModelOverrides.resolve(catalog.resolve, qualified);
    },
    dataDir: config.dataDir,
    executionEnabled: demo == null && useNativeSandbox,
    environment: serverEnv,
    factory: demo?.harnessProviderFactory ?? const HarnessProviderFactory(),
    onWarning: CcHostLog.warning,
  );
  await _bootStep('recovering skill evaluations', skillEvaluationService.start);
  fleetOps.addAll(learning.attachSkillEvaluation(skillEvaluationService));
  fleetWatchQueries.addAll(
    buildSkillEvaluationWatchQueries(skillEvaluationService),
  );
  unawaited(fleetScheduler.ensureLocalWorker(_detectLocalWorkerCapabilities()));

  // PR workbench: idempotently ensure a PR has a backing space (mode review),
  // linked via the review-space association and kick off provisioning of its
  // repo worktree at the PR head. Reused by chat/terminal/file surfaces so the
  // whole PR page hangs off one space. Returns {space_id, provisioning}.
  final ensurePrSpace = _prSpaceEnsurer(
    reviewSpaceRepository: reviewSpaceRepository,
    messagingRepository: messagingRepository,
    workspaceDbs: workspaceDbs,
    spaceProvisioningService: spaceProvisioningService,
    eventBus: eventBus,
  );

  _bootMark('wiring spaces + environments');
  // Close the loop for the `messaging.createSpace` body wired into the pipeline
  // executor above: the review pipeline and the PR workbench now resolve the
  // PR's space through one implementation, so they can never disagree about
  // which room (and therefore which checkout) a pull request has.
  //
  // It WAITS for the checkout before returning. Provisioning is event-driven
  // and asynchronous, so returning at row-creation time would release the three
  // reviewer steps against an empty `repos/` — they would read nothing, find
  // nothing, and report a clean review of a tree that had not been cloned yet.
  ensureReviewSpaceFn =
      ({
        required String workspaceId,
        required String repoFullName,
        required int prNumber,
        required String prExternalId,
        String title = '',
      }) async {
        final ensured = await ensurePrSpace(
          workspaceId: workspaceId,
          repoFullName: repoFullName,
          prNumber: prNumber,
          prExternalId: prExternalId,
          title: title,
        );
        final spaceId = ensured['space_id'] as String?;
        if (spaceId == null || spaceId.isEmpty) {
          return null;
        }
        await awaitPrSpaceProvisioning(
          messaging: messagingRepository,
          workspaceId: workspaceId,
          spaceId: spaceId,
          prNumber: prNumber,
        );
        return spaceId;
      };

  /// Starts an AI review of a pull request: the `pr_review` PIPELINE, which is
  /// the only implementation.
  ///
  /// There used to be a second one — `ReviewHubService` — reached by the "Ask
  /// AI" button and the `start_ai_review` tool while the PR page's overflow
  /// action started the pipeline. Two orchestrators meant different rooms,
  /// different repo scoping and different output depending on which affordance
  /// you happened to press. Every entry point now lands here.
  ///
  /// The trigger payload is assembled SERVER-side because it needs the
  /// workspace-scoped repo id and the PR's forge id; a client assembling its
  /// own copy is how the two paths came to disagree in the first place.
  Future<Map<String, dynamic>> startPrReview({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    String? userId,
    String? level,
    bool forceFullReview = false,
  }) async {
    // An explicit level overrides the workspace default for this run only. A
    // stored value that no longer parses falls back rather than failing the
    // request — the level governs how much of a review is reported, and
    // refusing to review because a setting is stale is the worse outcome.
    final resolvedLevel =
        ReviewLevel.fromWire(level) ??
        ReviewLevel.fromWire(
          await workspaceSettingsRepository.get(
            workspaceId,
            kReviewLevelSettingKey,
          ),
        ) ??
        ReviewLevel.defaultLevel;
    final linkedRepo = await resolveLinkedReviewRepo(workspaceId, owner, repo);
    // Read as automation bounded by whoever asked (the caller, the member
    // who @mentioned the bot, or who added the review label).
    final gh = await githubClients
        .forOwner(workspaceId, owner, actingUserId: userId)
        .pr
        .getPullRequest(owner, repo, prNumber);
    if (gh == null) {
      throw const NotFoundException('Pull request not found');
    }
    final pr = pullRequestFromGitHub(gh, repoFullName: '$owner/$repo');
    final prExternalId = pr.externalId.isNotEmpty
        ? pr.externalId
        : await resolvePrExternalId(
            workspaceId: workspaceId,
            owner: owner,
            repo: repo,
            prNumber: prNumber,
          );
    if (demo != null) {
      throw const ValidationException(
        'Pipeline execution is disabled on this host.',
      );
    }
    final run = await pipeline.engine.start(
      'pr_review',
      workspaceId: workspaceId,
      requestedByUserId: userId,
      triggerEventType: 'manual',
      triggerPayload: {
        'workspace_id': workspaceId,
        // The workspace-scoped repo id, so a node that scopes its checkout
        // resolves rather than silently falling back to every repo.
        'repo_id': linkedRepo.id,
        'repo_owner': owner,
        'repo_name': repo,
        'repo_full_name': '$owner/$repo',
        'pr_number': prNumber,
        'pr_external_id': prExternalId,
        'pr_title': pr.title,
        'author': pr.author?.login ?? '',
        // The commit this review is ABOUT. Recorded so a later push can be
        // detected as making the review stale — without it, a review has no
        // way to say which version of the code it read.
        'head_sha': pr.headSha,
        kReviewLevelStateKey: resolvedLevel.wireName,
        if (forceFullReview) 'force_full_review': true,
      },
    );
    // A null run is the engine's duplicate guard: a review for this PR is
    // already in flight. Report that rather than a failure — it is the same
    // space either way.
    //
    // Resolved WITHOUT waiting for the checkout: the caller needs the room's
    // id, and the pipeline's own first step is what holds the reviewers back
    // until the tree is there. Waiting here too kept the request open for as
    // long as a cold checkout takes, past the client's RPC timeout, so a
    // review that had started was reported as one that failed to.
    final ensured = await ensurePrSpace(
      workspaceId: workspaceId,
      repoFullName: '$owner/$repo',
      prNumber: prNumber,
      prExternalId: prExternalId,
      title: pr.title,
    );
    final spaceId = ensured['space_id'] as String?;
    return {
      'status': run == null ? 'already_running' : 'started',
      'space_id': spaceId ?? '',
      'pr_external_id': prExternalId,
      if (run != null) 'pipeline_run_id': run.id,
    };
  }

  // PR comments that @mention a workspace's GitHub App bot, replies inside its
  // review threads, and PRs carrying the review label become turns in the PR's
  // review space here, and the answering agent's completed turn is posted back
  // on GitHub. GitHub's only push channel for an app is a webhook, which needs
  // an inbound URL this server deliberately does not require (and Connect
  // must never see PR content) — so a polling sweep is the transport, at the
  // cost of a sweep interval of latency.
  //
  // The author (or labeller) maps to a writing member by numeric GitHub id,
  // else is ignored silently; the member's own 👀 claims the work across
  // servers; the run executes on their behalf and the reply posts with a
  // `bot` token bounded by them, attributed "**Control Center** (for @…)".
  final prSpace = buildPrSpaceSeam(
    enabled: demo == null,
    resolvePrExternalId: resolvePrExternalId,
    ensureReviewSpace: ensureReviewSpaceFn,
    agents: agentRepository,
    githubFor: githubClientForOwner,
    resolveLinkedRepo: resolveLinkedReviewRepo,
    credentials: forgeCredentials,
    diffSource: localGitPrDiffSource,
    conversations: conversationRepository,
    messaging: messagingService,
    messagingRepository: messagingRepository,
  );

  // Comment authors and labellers map to members by numeric GitHub id, read
  // from the same credential slot the member's GitHub calls use.
  final githubLoginDirectory = GitHubLoginDirectory(
    members: membershipRepository,
    credentials: (userId, workspaceId) async =>
        (await forgeCredentials.storedCredential(
          ForgeHost.github,
          userId,
          workspaceId: workspaceId,
        ))?.token,
    eventBus: eventBus,
    githubSignInChanges: forgeCredentials.changes
        .where((change) => change.forge == ForgeHost.github)
        .map(
          (change) => (userId: change.userId, workspaceId: change.workspaceId),
        ),
  );
  // A restored or imported workspace file rewrote memberships, grants and
  // policies underneath these caches.
  invalidateOnAuthorityRewrite(
    eventBus: eventBus,
    memberships: membershipRepository,
    githubLogins: githubLoginDirectory,
    repoIndex: repoWorkspaceIndex,
    prVisibility: prRepoVisibility,
    repoAccess: repoAccess,
  );
  final prFeedbackActions = GitHubPrFeedbackActions(
    reviewSpaces: reviewSpaceRepository,
    messaging: messagingRepository,
    runSnapshots: reviewRunSnapshotRepository,
    findingStatus: reviewFindingStatusService,
    memoryFacts: memoryFactRepository,
    resolveDomain: resolveDomainUseCase,
    publisher: reviewPublisherService,
    githubPrClientFor: (workspaceId, owner, {actingUserId}) => githubClients
        .forOwner(workspaceId, owner, actingUserId: actingUserId)
        .pr,
    isWritingMember: (workspaceId, accountId) async =>
        (await githubLoginDirectory.memberForAccountId(
          workspaceId,
          accountId,
        ))?.role.canWrite ??
        false,
  );
  final prConversationBridge = GitHubPrConversationBridge(
    gatewayFor: githubAutomation.prConversationGateway,
    loginDirectory: githubLoginDirectory,
    messaging: messagingService,
    messagingRepository: messagingRepository,
    pendingReplies: DaoPendingPrReplyRepository(workspaceDbs),
    startReview: startPrReview,
    startFullReview:
        ({
          required String workspaceId,
          required String owner,
          required String repo,
          required int prNumber,
          required String userId,
        }) => startPrReview(
          workspaceId: workspaceId,
          owner: owner,
          repo: repo,
          prNumber: prNumber,
          userId: userId,
          forceFullReview: true,
        ),
    onRememberRule: prFeedbackActions.rememberRule,
    onIgnoreFinding: prFeedbackActions.ignoreFinding,
    onResolveThread: prFeedbackActions.resolveThread,
    onRefreshSummary: prFeedbackActions.refreshSummary,
    // The bridge hands the PR number; the space seam wants the PR's node id
    // (the review-space association key), which `startPrReview` resolves the
    // same way for its own path — reuse the same resolver so a
    // mention-started question and a UI-opened workbench can never disagree
    // about which room a PR lives in.
    ensureSpace: prSpace.ensureSpace,
    // A question on a PR with no review running lands in an empty space; the
    // seeded coordinator is who wakes up for it.
    defaultAnswerer: prSpace.defaultAgent,
    eventBus: eventBus,
    onWarning: CcHostLog.warning,
  )..start();
  final prConversationPoller = PrConversationPollingService(
    bridge: prConversationBridge,
    workspacesForRepo: repoWorkspaceIndex.workspacesFor,
    // CROSS-WORKSPACE BY DESIGN: the interactive-follow-up set is every PR
    // that already has a review space, in whatever workspace owns it — the
    // poller must watch those threads wherever they live. Per-workspace scoped
    // reads over the workspace registry, the same shape RepoWorkspaceIndex
    // uses.
    associatedPullRequests: () async {
      final out = <AssociatedPullRequest>[];
      final workspaces = await workspaceRepository.watchAll().first;
      for (final workspace in workspaces) {
        if (workspace.deletedAt != null) {
          continue;
        }
        final associations = await reviewSpaceRepository
            .watchByWorkspace(workspace.id)
            .first;
        for (final association in associations) {
          out.add(
            AssociatedPullRequest(
              workspaceId: workspace.id,
              repoFullName: association.repoFullName,
              prNumber: association.prNumber,
            ),
          );
        }
      }
      return out;
    },
    // Strictly per workspace: each one searches and replies with its own
    // credentials, never a sibling's, on its own lane's cadence.
    listIdentities: () async {
      final out = <PrConversationAppIdentity>[];
      for (final workspace in await workspaceRepository.watchAll().first) {
        if (workspace.deletedAt != null) {
          continue;
        }
        final presence = await githubClients.botPresence(workspace.id);
        if (presence == null) {
          continue;
        }
        out.add(
          PrConversationAppIdentity(
            workspaceId: workspace.id,
            botLogin: presence.botLogin,
            lane: await githubClients.laneFor(workspace.id),
            gateway: githubAutomation.prConversationGateway(workspace.id),
          ),
        );
      }
      return out;
    },
    rateBudget: githubClients.rateBudget,
    // One dedupe store for every workspace (keys and watermarks are
    // namespaced per workspace inside it), in global.db's server_meta — the
    // same place the viewer-activity poller keeps its state.
    loadDedupeState: () =>
        globalDb.workspaceRouteDao.meta('githubPrConversationDedupe'),
    saveDedupeState: (state) =>
        globalDb.workspaceRouteDao.setMeta('githubPrConversationDedupe', state),
    listReviewCommentReactions:
        ({
          required String workspaceId,
          required String owner,
          required String repo,
          required int commentId,
        }) => githubClients
            .forOwner(workspaceId, owner)
            .pr
            .listReviewCommentReactions(owner, repo, commentId: commentId),
    onFindingThumbsDown: prFeedbackActions.handleThumbsDown,
  );
  // demo: polling PR conversations is GitHub egress, and there is no forge
  // credential to poll with.
  if (demo == null) {
    prConversationPoller.start();
  }

  // Merged reverse-dependency subgraph for a whole cohort (the Review Hub's
  // deep-dive impact view): the dominant symbol of each of the cohort's files,
  // each symbol's impact radius, merged and deduped with per-node minimal hop
  // depth. Same dominant-symbol selection as the cohort computation.
  Future<Map<String, dynamic>> reviewCohortImpactFn({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
    required String cohortKey,
    required String userId,
    int depth = 2,
  }) async {
    final empty = {
      'indexed': false,
      'nodes': const <Object?>[],
      'edges': const <Object?>[],
    };
    final linked = await resolveLinkedReviewRepo(workspaceId, owner, repo);
    final prExternalId = await resolvePrExternalId(
      workspaceId: workspaceId,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
    );
    final cohorts = await reviewCohortRepository.forPr(
      workspaceId,
      prExternalId,
    );
    ReviewCohort? cohort;
    for (final c in cohorts) {
      if (c.cohortKey == cohortKey) {
        cohort = c;
        break;
      }
    }
    if (cohort == null || cohort.filePaths.isEmpty) {
      return empty;
    }
    return cohortImpactPayload(
      dao: workspaceDbs.codeIndexOf(workspaceId).codeGraphDao,
      repoId: linked.id,
      filePaths: cohort.filePaths,
      cohortKey: cohortKey,
      depth: depth,
    );
  }

  // The agent-facing entry to the SAME flow the UI's "Ask AI" action uses.
  mcpRegistry.register(
    StartAiReviewTool(
      start:
          ({
            required String workspaceId,
            required String owner,
            required String repo,
            required int prNumber,
            String? requestedByUserId,
            String? level,
          }) => startPrReview(
            workspaceId: workspaceId,
            owner: owner,
            repo: repo,
            prNumber: prNumber,
            userId: requestedByUserId,
            level: level,
          ),
    ),
  );

  // Resolves (creating + provisioning if needed) the on-disk PR-head worktree
  // for a pull request, reusing the SAME space worktree the in-app workbench
  // edits — there is no separate `pr_worktrees/` checkout anymore. Ensures the
  // PR space, waits for the background provisioner to check the repo out at
  // the PR head, then returns that worktree's path. Used by the "open in editor"
  // ops and the review-studio visual axis.
  Future<Set<String>> prRepoIds(String workspaceId, String repoFullName) async {
    final linked = await workspaceRepository
        .watchReposForWorkspace(workspaceId)
        .first;
    return {
      for (final r in linked)
        if ('${r.remoteOwner}/${r.remoteName}' == repoFullName) r.id,
    };
  }

  Future<String> ensurePrWorktreePath({
    required String workspaceId,
    required String repoFullName,
    required int prNumber,
    required String prExternalId,
    String title = '',
    String? repoId,
  }) async {
    final res = await ensurePrSpace(
      workspaceId: workspaceId,
      repoFullName: repoFullName,
      prNumber: prNumber,
      prExternalId: prExternalId,
      title: title,
    );
    final spaceId = res['space_id'] as String;

    // Wait for the (event-driven, idempotent) provisioner to finish the PR-head
    // checkout. An already-ready space returns on the first poll.
    await awaitPrSpaceProvisioning(
      messaging: messagingRepository,
      workspaceId: workspaceId,
      spaceId: spaceId,
      prNumber: prNumber,
    );

    final rows = repoId != null && repoId.isNotEmpty
        ? [
            ?await isolatedRepoRepository.forUnitRepo(
              workspaceId,
              spaceId,
              repoId,
            ),
          ]
        : await isolatedRepoRepository.forSpace(workspaceId, spaceId);
    if (rows.isEmpty) {
      throw StateError('PR worktree not available for #$prNumber');
    }
    // A PR space can hold a second repo (an environment role adds one), so
    // "its worktree" is the one of the repo under review, not the first row.
    final prRepos = await prRepoIds(workspaceId, repoFullName);
    final row = rows.where((r) => prRepos.contains(r.repoId)).firstOrNull;
    if (row == null) {
      throw StateError('PR worktree not available for #$prNumber');
    }
    return row.path;
  }

  // Re-syncs a PR space's worktree to its PR head (from the review association)
  // on [actingUserId]'s sign-in; null is automation (an environment following).
  Future<Map<String, dynamic>> syncPrWorktree({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String? actingUserId,
  }) async {
    final assoc = await reviewSpaceRepository
        .watchBySpace(workspaceId, spaceId)
        .first;
    if (assoc == null) {
      return {'ok': false, 'error': 'not a PR channel'};
    }
    // Only the repo under review has a PR head. A second repo in the space
    // follows its own branch, and fetching this pull request's ref there would
    // check out an unrelated pull request of that repo.
    if (!(await prRepoIds(workspaceId, assoc.repoFullName)).contains(repoId)) {
      return {'ok': true, 'skipped': true};
    }
    final res = await repoIdeData.syncToPrHead(
      workspaceId,
      spaceId,
      repoId,
      headRef: 'refs/pull/${assoc.prNumber}/head',
      branch: 'pr/${assoc.prNumber}',
      actingUserId: actingUserId,
    );
    return res ?? {'ok': false, 'error': 'no worktree'};
  }

  // Space environments: built here because they need terminals, rigs and the
  // PR worktree sync. Absent on a demo server, which runs no host processes.
  final environmentService = demo != null
      ? null
      : wireServerEnvironments(
          dataDir: config.dataDir,
          workspaceDbs: workspaceDbs,
          globalDb: globalDb,
          events: eventBus,
          terminals: terminalSessions,
          rigs: rigService,
          messaging: messagingRepository,
          repos: servedRepos,
          isolated: isolatedRepoRepository,
          reviewSpaces: reviewSpaceRepository,
          isolation: repoIsolation,
          filesystem: workspaceFilesystem,
          workspaces: workspaceRepository,
          provisioning: spaceProvisioningService,
          githubClientForOwner: githubClientForOwner,
          members: membershipRepository,
          syncPrWorktree: syncPrWorktree,
          worktreeTasks: lateWorktreeTasks,
          environments: lateEnvironments,
          sandboxManager: sandboxManager,
          gateway: agentRunGateway,
          actionGuard: actionGuard,
          mcpRegistry: mcpRegistry,
        );

  // One provider-side app per WORKSPACE, dialed OUTBOUND (Slack: Socket Mode —
  // `apps.connections.open` + a WebSocket), so a server behind NAT with no tunnel
  // receives mentions, DMs and slash commands without any inbound endpoint.
  // Constructed here (the ops below need it) but not started until after the
  // ready banner — a chat app that is slow to answer must never delay boot.
  //
  // The registry is the whole extension point: adding Discord is one more plugin
  // in this list, with no change to the connector, the ops or the client.
  //
  // Slack runs in one of two modes per workspace: its own app over Socket Mode,
  // or the shared Control Center app installed through Connect.
  final slackGrants = _wireSlackConnectGrants(
    connectSettings: connectSettings,
    connectClient: connectClient,
    demo: demo != null,
  );
  final slackChat = SlackChatProviderPlugin(
    httpClientFactory: createHttpClient,
    connect: slackGrants,
  );
  final chatConnector = ChatConnector(
    registry: ChatProviderRegistry([slackChat]),
    store: FileChatConnectionStore(dataDir: config.dataDir),
    // The SAME registry the dispatch stack publishes turn deltas into, so a chat
    // reply streams token-by-token instead of waiting for the DB's 2s
    // crash-insurance write.
    streamRegistry: streamRegistry,
    messaging: messagingService,
    messages: messagingRepository,
    agents: agentRepository,
    spaceLinks: DaoChatSpaceLinkRepository(workspaceDbs),
    userLinks: DaoChatUserLinkRepository(workspaceDbs),
    users: userRepository,
    members: membershipRepository,
    tickets: ticketWorkflow,
    // CROSS-WORKSPACE BY DESIGN: the boot reconciler needs the workspace
    // registry to know which workspaces to bring up; every step after this
    // works with one workspace id in hand.
    listWorkspaceIds: () async =>
        (await workspaceRepository.watchAll().first).map((w) => w.id).toList(),
    eventBus: eventBus,
    // The "View in Control Center" links on chat task cards. They point at THIS
    // server's `/open/…` bounce page, which is what converts an https link a
    // chat product will accept into the desktop's `control-center://` deep link.
    // A loopback URL is kept deliberately: the solo operator clicks it on the
    // same machine the server runs on.
    deepLinks: ChatDeepLinks.fromServerUrl(config.publicUrl),
  );
  if (demo == null) {
    providerSignIn.register(
      SlackSignInLane(connector: chatConnector, plugin: slackChat),
    );
  }

  // Where the `/backup/*` routes put transient bytes: an upload on its way in
  // and a snapshot archive on its way out. Both are deleted by the route that
  // made them, on every path out — this directory is a workbench, not a store.
  final backupTransferStagingDir = '${config.dataDir}/backups/transfer';

  final serverExtraOps = buildServerExtraOps(
    conversationReads: conversationReadRepository,
    notificationFeedRepository: notificationFeedRepository,
    // usectrl.dev/blog/releases.md (token-less). The thin client parses it with
    // `ChangelogRelease.parseMarkdown`.
    fetchChangelog: () => ChangelogService(createHttpClient()).fetchMarkdown(),
    // On the acting user's own sign-in, like `github.userProfile`; not signed
    // in (and every demo visitor) is no calendar.
    githubContributions: (login, actingUserId, {required force}) async {
      if (!await hasGitHubForActor(actingUserId)) {
        return null;
      }
      return githubProfileCache.getUserContributions(
        actingUserId: actingUserId,
        login: login,
        force: force,
        load: () async => (await githubClientForActor(
          actingUserId,
        ).graphql.getUserContributions(login: login))?.toJson(),
      );
    },
    claudeAccounts: demo?.claudeAccounts ?? claudeAccountStore,
    claudeSessionSettings: claudeSessions.settings,
    fleetOps: fleetOps,
    fleetWatchQueries: fleetWatchQueries,
    telemetryConfig: telemetry.config,
    serverAudit: serverAuditRepository,
    userActivity: userActivityRepository,
    isServerOwner: isServerOwner,
    prData: spaceData,
    spaceFolders: spaceFolders,
    codeModeSettings: codeModeSettings,
    codeModeHost: codeMode.hostFacts,
    codeExecutions: codeMode.executions,
    // The headless server hosts its own MCP HTTP server; the `mcp.*` ops drive
    // this control so a connected client can start/stop it and the owner can
    // read or rotate its token. demo: no MCP server control, so /mcp and /sse
    // are never mounted.
    mcpServer: demo != null ? null : mcpControl,
    workspaceMcpServers: demo != null ? null : workspaceMcpServers,
    mcpClientControl: demo != null ? null : mcpClientControl,
    // demo: no owner to notify.
    serverNotices: demo != null ? null : DaoServerNoticeRepository(globalDb),
    agentGoalRunRepository: agentGoalRunRepository,
    guidedGoals: messagingService,
    rebacEngine: rebacEngine,
    rebacRepository: rebacRepository,
    goalApproveCompletion: goalSupervisor.approveCompletion,
    wakeQueue: () => runQueues.wakeQueue,
    wakes: wakeRepository,
    wakeRules: () => wakeRules.service,
    wakeRuleRepository: wakeRules.rules,
    peerAsks: peers.asks,
    learning: learning,
    agentRepository: agentRepository,
    workspaceFilesystem: workspaceFilesystem,
    workspaceRepository: workspaceRepository,
    membershipRepository: membershipRepository,
    // demo: no sign-in to any provider.
    providerSignIn: demo != null ? null : providerSignIn,
    // demo: no Connect, no GitHub App to create or install.
    connectOps: demo != null
        ? const []
        : [
            ...buildConnectOps(
              settings: connectSettings,
              connect: connectClient,
              apps: providerApps,
              klipy: klipyGifs,
              slackOwnApp: () =>
                  chatConnector.anyOwnConnection(ChatProvider.slack),
              onChanged: () async => githubClients.forgetAll(),
              keyRotation: InstallKeyRotation(signIn: providerSignIn),
            ),
            ...buildWorkspaceConnectOps(
              workspaceRepository: workspaceRepository,
              settings: connectSettings,
              connect: connectClient,
              apps: providerApps,
              workspaceGitHub: workspaceGitHub,
              workspaceApps: workspaceProviderApps,
              klipy: klipyGifs,
              slackOwnApp: (workspaceId) => chatConnector.hasOwnConnection(
                workspaceId,
                ChatProvider.slack,
              ),
            ),
            ...buildGitHubAppOps(
              clients: githubClients,
              manifest: githubManifest,
              pairingServerUrl: config.publicUrl,
              repos: repoRepository,
            ),
          ],
    pairingServerUrl: config.publicUrl,
    eventBus: eventBus,
    contextInspection: ContextInspectionService(
      agentRepository: agentRepository,
      conversationRepository: conversationRepository,
      messagingRepository: messagingRepository,
      modeResolver: conversationModeResolver,
      filesystem: workspaceFilesystem,
      mcpRegistry: mcpRegistry,
      mcpServers: (workspaceId) => mcpServerRunAccess.forRun(
        workspaceId: workspaceId,
        requestedByUserId: null,
        personalUserId: null,
      ),
      fileSearch: CcNativesFileSearchPort(fileSearch: ideFileSearch),
      codeRunnerAvailability: () => codeMode.publicAvailability,
      codeModeLimits: codeModeSettings.limitsFor,
      memoryContextUseCase: memoryContextUseCase,
      sandboxManager: useNativeSandbox ? sandboxManager : null,
      confirmationPort: confirmationPort,
      protectedPathsResolver: protectedPathsResolver,
      toolDeferralEnabled: config.toolDeferralEnabled,
      conversationContextUseCase: conversationContextUseCase,
      modelWindowOf: (qualified) => harnessModelOverrides
          .resolve(modelCatalogService.catalogSync().resolve, qualified)
          ?.limits
          .context,
      claudeCodeWindowOf: claudeCodeModels.contextWindowOf,
    ),
    weatherService: weatherService,
    fontCatalog: fontCatalog,
    filterLists: filterLists,
    modelsDevSource: modelsDevSource,
    modelCatalogService: modelCatalogService,
    soundscapeHub: soundscapeHub,
    chatConnector: chatConnector,
    userRepository: userRepository,
    ssoSettings: ssoSettings,
    workspaceGitHubApps: demo != null ? null : workspaceGitHub,
    workspaceProviderApps: demo != null ? null : workspaceProviderApps,
    klipyGifs: demo != null ? null : klipyGifs,
    calendarWrites: serverCalendar.writes,
    codeGraphRepository: DaoCodeGraphRepository(
      workspaceDbs,
      embeddingService: embeddingService,
    ),
    codeGraphTree: CodeGraphTreeService(
      repoRepository: servedRepos,
      workspaceRepository: servedWorkspaces,
      isolatedRepoRepository: isolatedRepoRepository,
    ),
    codeGraphRepos: codeGraphRepos,
    prMergeConflicts: prSpace.mergeConflicts,
    prReminders: prReminderStore,
    // Per-repo forge reads by coordinate: the caller's own forge sign-in must
    // read the repo (PR visibility), on top of their grant.
    forgeReadAccess: prRepoVisibility.requireForgeAccess,
    // The compose-PR reads on each repo's own forge, as the caller. demo: the
    // `forge.` prefix is refused by the demo profile and no credential exists.
    forgeClientFor: demo != null ? null : forgePrClientForRepo,
    forgeConnections: demo != null ? null : forgeCredentials,
    // demo: no automation tokens to hold (`forge.` is refused there too).
    forgeAutomationTokens: demo != null ? null : forgeAutomationTokens,
    commitSigningKeys: demo != null ? null : commitSigningKeys,
    // A token saved or cleared changes what the next sweep may read.
    onAutomationTokensChanged: (workspaceId) =>
        unawaited(openPrPoller.refreshNow(workspaceId)),
    databaseBackup: databaseBackupService,
    conversationTitles: conversationTitleService,
    messagingRepository: messagingRepository,
    conversationRepository: conversationRepository,
    requireConversationSpace: (workspaceId, conversationId, userId) async {
      final conversation = await conversationRepository.getById(
        workspaceId: workspaceId,
        conversationId: conversationId,
      );
      if (conversation == null) {
        throw const NotFoundException('conversation not found');
      }
      await spaceData.requireSpace(workspaceId, userId, conversation.spaceId);
    },
    workspaceSettings: workspaceSettingsRepository,
  );

  demoReview = demo == null
      ? null
      : DemoReviewService(
          runs: pipelineRunRepository,
          pipelines: pipelineRepository,
          messaging: messagingRepository,
          workProducts: workProductRepo,
          reviewSpaces: reviewSpaceRepository,
          axes: reviewAxisResultRepository,
          databases: workspaceDbs,
        );

  _bootMark('assembling the RPC catalog');
  final linkPreviews = _linkPreviewFetchers(forActor: githubClientForActor);
  final catalog = buildRemoteRpcCatalog(
    manualPairingEnabled: ssoSettings.isPairingEnabled,
    // The demo's one outbound marketing read: the project's own star count,
    // cached server-side inside the wiring. Null on a production server, which
    // is what keeps `demo.repoStars` structurally absent there.
    demoRepoStars: demo?.repoStats.current,
    // demo: the editor can save a pipeline. A `pipeline.bashScript` step is
    // refused in the handler — that body is a shell on this host.
    rejectBashNodes: demo != null,
    // The same file the signed `/workspace/logo` route serves, handed back
    // over the RPC channel for clients that have no HTTP route here at all —
    // which is every client whose only path is the broker relay. The op is
    // workspace-scoped, so membership is checked by the dispatcher before
    // this runs; `getById` is id-scoped, so a foreign workspace resolves to
    // nothing rather than to another tenant's mark.
    workspaceLogoBytes: ({required workspaceId}) async {
      final ws = await workspaceRepository.getById(workspaceId);
      final path = ws?.logoPath;
      if (path == null ||
          !isWorkspaceLogoPath(
            workspaceDirPath(config.dataDir, workspaceId),
            path,
          )) {
        return null;
      }
      final file = File(path);
      return file.existsSync() ? await file.readAsBytes() : null;
    },
    ensurePrSpace: ensurePrSpace,
    // demo: no worktrees to provision.
    ensurePrWorktree: demo != null ? null : ensurePrWorktreePath,
    // demo: no worktrees to sync.
    syncPrWorktree: clientPrSync(environmentService, syncPrWorktree),
    extraOps: serverExtraOps.ops,
    webPushService: webPushService,
    extraWatchQueries: serverExtraOps.watches,
    spaceProvisioningLog: spaceProvisioningLog,
    // Identity & membership (multi-user access): the users/members/invites/
    // prefs/activity ops + the invite service, plus the bootstrap owner (the
    // admin of server-global surfaces like the device registry).
    userRepository: userRepository,
    membershipRepository: membershipRepository,
    inviteRepository: inviteRepository,
    userActivityRepository: userActivityRepository,
    userPreferencesRepository: userPreferencesRepository,
    workspaceSettingsRepository: workspaceSettingsRepository,
    serverSettingsRepository: serverSettingsRepository,
    inviteService: inviteService,
    approvalRouting: approvalEscalation,
    serverOwnerUserId: ownerUserId,
    repoPathGuard: repoPathGuard,
    // Per-user GitHub tokens (self-service `credentials.*` ops); the SAME
    // store instance the dispatch adapter reads, so a token saved over RPC is
    // immediately used by the member's next run.
    // demo: no per-user credential storage.
    userCredentials: demo != null ? null : userCredentials,
    ticketRepository: ticketRepository,
    projectRepository: projectRepository,
    // Read-only sync-health surface (§188): the client watches these to show
    // per-vendor last-sync + error streak. Cheap stateless DAO wrappers over
    // the same ticketSyncDao the sync engine writes to.
    syncConfigRepository: DaoTicketSyncConfigRepository(
      workspaceDbs,
      webhookSecrets,
    ),
    syncLogRepository: DaoTicketSyncLogRepository(workspaceDbs),
    // Manual "sync now" trigger (§188). Deferred: the engine is constructed
    // later in bootstrap; this closure is only invoked when an RPC arrives.
    // demo: no vendor sync — that is outbound network.
    ticketSyncNow: demo != null
        ? null
        : ({required String workspaceId, String? vendor}) =>
              ticketSyncEngineRef!.pullNow(
                workspaceId: workspaceId,
                vendor: vendor,
              ),
    ticketWorkflow: ticketWorkflow,
    messagingRepository: messagingRepository,
    // The other half of `ask_user`: `messaging.updateMessage` hands the
    // client's persisted answer to this service, which completes the run
    // blocked on it. Same instance the dispatch adapter asks through.
    agentQuestions: agentQuestions,
    // Backs `blob.put` — a human pasting a screenshot into the composer. Same
    // store the agent's own screenshots land in, so both directions of the
    // image lane share one directory and one lifecycle.
    blobStore: blobStore,
    fileCatalog: fileCatalog,
    // Space repo-selection teardown (`messaging.setSpaceRepos`): the same
    // provisioner that materializes a space's worktrees destroys the ones a
    // deselection orphans.
    provisioner: conversationProvisioner,
    // Live turn relay: the same registry the dispatch stack publishes into,
    // so `messaging.watchSpaceTurns` streams tokens as they arrive — and,
    // keyed by run id, so `agent_run_log.watchRunTranscript` streams a
    // subagent's own activity.
    streamRegistry: streamRegistry,
    // Durable per-run activity timelines, for replaying a finished run.
    runTranscriptRepository: runTranscriptRepository,
    // Server-computed messaging aggregates (SQL projection on the concrete
    // DAO repository): per-space sidebar signals and conversation size.
    watchSpaceActivity: messagingRepository.watchSpaceActivity,
    watchConversationTokens: messagingRepository.watchConversationTokens,
    watchUserPromptHistory: messagingRepository.watchUserPromptHistory,
    // Conversations (parallel streams / "parentheses" inside a space).
    conversationRepository: conversationRepository,
    conversationTitles: conversationTitleService,
    watchConversationsForSpace: (workspaceId, spaceId) => conversationRepository
        .watchForSpace(workspaceId: workspaceId, spaceId: spaceId),
    workspaceRepository: workspaceRepository,
    newsfeedRepository: newsfeedRepository,
    agentRepository: agentRepository,
    agentRunLogRepository: agentRunLogRepository,
    repoRepository: repoRepository,
    spaceRepoAccess: spaceRepoAccess,
    verifyRepoLink: _repoLinkVerifier(
      githubClients: githubClients,
      forgeLinkChecker: forgeLinkChecker,
      forgeAutomationTokens: forgeAutomationTokens,
      repoAccess: repoAccess,
    ),
    // demo: no host processes.
    environments: environmentService,
    memoryDomainRepository: memoryDomainRepository,
    memoryAccessGrantRepository: memoryAccessGrantRepository,
    agentWorkingMemoryRepository: agentWorkingMemoryRepository,
    memoryFactRepository: memoryFactRepository,
    memoryPolicyRepository: memoryPolicyRepository,
    providerPolicyRepository: providerPolicyRepository,
    // PRD 24 §4: the same policy store the ActionGuard enforces with, exposed
    // for the agent-permissions matrix/probe RPC ops.
    actionPolicyRepository: actionPolicyRepository,
    // Stage 2 governance: custom roles, the audit spine's read/verify/export
    // surface, and the install-wide managed clamp.
    workspaceRoleRepository: workspaceRoleRepository,
    guardDecisionRepository: guardDecisionRepository,
    managedPolicy: managedPolicy,
    sandboxExecGrantRepository: sandboxExecGrantRepository,
    // Skill sources (the GitHub catalogs) + their browse/install/uninstall
    // ops; the installed-skills scan/status/save ops + quarantine detach
    // enforcement.
    skillBundles: skillBundles,
    skillSources: skillSourceStore,
    skillSourceCatalogFor: skillSourceCatalogFor,
    skillAnalysis: skillAnalysis,
    // Backs `skills.repoSkills`: the same gate the dispatch-time projector
    // uses, so the composer's palette and a slash command agree on what a
    // repo's skills are.
    skillScanner: skillScanner,
    // Built-in harness provider/credential brain (PRD 13): same store the
    // dispatch path reads, plus the OAuth broker, so a key/login saved over RPC
    // is immediately usable by a dispatched agent.
    harnessCredentialStore: harnessCreds,
    harnessOAuthBroker: harnessOAuthBroker,
    // The demo factory answers model catalogs from static data and throws on
    // completion. The default factory would dial each provider's /models
    // endpoint with the fictional keys.
    harnessProviderFactory:
        demo?.harnessProviderFactory ?? const HarnessProviderFactory(),
    harnessModelOverrides: harnessModelOverrides,
    reviewSpaceRepository: reviewSpaceRepository,
    isolatedRepoRepository: isolatedRepoRepository,
    voiceProfileRepository: voiceProfileRepository,
    // `ide.openPrInEditor` launches the chosen editor on this host through
    // [NativeEditorLauncher], for the server owner only.
    editorLauncher: NativeEditorLauncher(),
    // Messaging IDE repo data ops: the Explorer file tree (`repos.searchFiles`),
    // the Source Control per-repo diff (`repos.changes`), the file viewer
    // (`repos.readFile`) and the aggregate conversation diff
    // (`conversation.changes`). All run on the SERVER over the checkouts +
    // worktrees it owns, so desktop and web get the same IDE.
    repoChanges: repoIdeData.repoChanges,
    repoChangesGrouped: repoIdeData.repoChangesGrouped,
    // demo: no git index mutation.
    repoStage: demo != null ? null : repoIdeData.stageFiles,
    // demo: no git index mutation.
    repoUnstage: demo != null ? null : repoIdeData.unstageFiles,
    repoFileContent: repoIdeData.readFile,
    repoFileSearch: repoIdeData.searchFiles,
    repoDirectoryListing: repoIdeData.listDirectory,
    repoContentSearch: repoIdeData.searchContentWithOptions,
    worktreeContentSearch: repoIdeData.searchWorktreeContentWithOptions,
    worktreeFileSearch: repoIdeData.searchFilesInWorktree,
    // demo: no git diffs without a checkout.
    conversationChanges: demo != null ? null : repoIdeData.conversationChanges,
    // IDE worktree mutate ops: the "untitled" draft save (⌘S) writes into the
    // conversation's CoW worktree and the Source Control "Revert" action
    // restores working-tree files to HEAD. Both run SERVER-SIDE over the
    // worktrees the host owns; absent on a host that owns no worktrees.
    // demo: no worktree writes; the demo has no repos at all.
    worktreeWriteFile: demo != null
        ? null
        : ({
            required workspaceId,
            required spaceId,
            required repoId,
            required path,
            required content,
          }) async {
            final r = await repoIdeData.writeFile(
              workspaceId,
              spaceId,
              repoId,
              path,
              content,
            );
            if (r == null) {
              return null;
            }
            return {'repoId': r.repoId, 'path': r.path};
          },
    // demo: no worktree writes.
    worktreeRevertFiles: demo != null
        ? null
        : ({
            required workspaceId,
            required spaceId,
            required repoId,
            required paths,
          }) async {
            final r = await repoIdeData.revertFiles(
              workspaceId,
              spaceId,
              repoId,
              paths,
            );
            if (r == null) {
              return null;
            }
            return {
              'repoId': r.repoId,
              'reverted': r.reverted,
              'skipped': r.skipped,
            };
          },
    // demo: nothing to read: no repos row is ever created.
    worktreeReadFile: demo != null
        ? null
        : ({
            required workspaceId,
            required spaceId,
            required repoId,
            required path,
          }) async {
            final r = await repoIdeData.readFileFromWorktree(
              workspaceId,
              spaceId,
              repoId,
              path,
            );
            if (r == null) {
              return null;
            }
            return {'content': r.content, 'binary': r.binary};
          },
    // demo: never commit or push from a public endpoint.
    worktreeCommitAndPush: demo != null ? null : repoIdeData.commitAndPush,
    // demo: never publish a branch from a public endpoint.
    worktreePublishBranch: demo != null ? null : repoIdeData.publishBranch,
    // demo: never fetch or push from a public endpoint.
    worktreeSyncBranch: demo != null ? null : repoIdeData.syncBranch,
    // demo: no checkout to switch, and no refs to list.
    worktreeListBranches: demo != null ? null : repoIdeData.listBranches,
    worktreeCheckout: demo != null ? null : repoIdeData.checkoutBranch,
    // demo: no worktree to act on, and nothing fetched or pushed.
    worktreeGit: demo != null ? null : repoIdeData,
    spaceStack: spaceStackService,
    spaceStackRepository: spaceStackRepository,
    // Remote agent-action approvals: the same registry the dispatch/MCP paths
    // publish to, exposed to clients over `confirmation.watchPending` +
    // `confirmation.respond` so a desktop/web/phone user can approve or deny.
    pendingConfirmationRegistry: pendingConfirmationRegistry,
    credentialBlockRegistry: credentialGateRegistry,
    meetingRepository: meetingRepository,
    // Live meeting recording over RPC (null when no ASR model is installed →
    // the recording ops stay absent and the web recorder reports unavailable).
    // demo: no audio capture.
    meetingRecording: demo != null ? null : meetingRecording,
    demoMeeting: demoMeeting,
    demoReview: demoReview,
    // Composer voice dictation over RPC (same null-when-no-ASR-model contract →
    // the `dictation.*` ops + `dictation.watchPartials` stay absent).
    // demo: no dictation.
    dictationService: demo != null ? null : dictationService,
    // On-device model download, handled by the SERVER: a connected web/thin
    // client drives status/install/cancel/uninstall over `models.*` and watches
    // live progress over `models.watch*`; the server performs the download +
    // unarchive under its data dir. (The desktop wires its in-process controllers
    // here instead — same `ModelControl` surface, different backing.)
    embeddingModelControl: embeddingModelControl,
    diarizationModelControl: diarizationModelControl,
    voiceModelControl: voiceModelControl,
    ticketLinkRepository: ticketLinkRepository,
    pipelineRunRepository: pipelineRunRepository,
    pipelineRunHistory: pipelineRunRepository,
    pipelineRepository: pipelineRepository,
    pipelineTriggerRepository: pipelineTriggerRepository,
    teamRepository: teamRepository,
    orchestrationRepository: orchestrationRepository,
    // Governance (PRD 09) read-only surface.
    goalRepository: goalRepository,
    todoRepository: todoRepository,
    notificationFeedRepository: notificationFeedRepository,
    // Durable supervised goals (`/goal` + `/loop`): the
    // `agentGoalRuns.watchForConversation` query + pause / resume / cancel ops.
    agentGoalRunRepository: agentGoalRunRepository,
    goalSupervisor: goalSupervisor,
    approvalRepository: approvalRepository,
    agentPresenceService: agentPresenceService,
    // Pairing management: a connected first-party (web) client can mint a
    // pairing for a phone that then dials THIS headless server directly. The
    // advertised URL is the server's configured public URL.
    pairedDeviceDao: globalDb.pairedDeviceDao,
    pairedDeviceSecretsPort: secrets,
    pairingServerUrl: config.publicUrl,
    descriptorService: descriptorService,
    // demo: no tunnels, no mDNS.
    networkRuntime: demo != null ? null : () => networkRuntimeHolder.value,
    presenceHub: presenceHub,
    workspaceDbs: workspaceDbs,
    takeoverService: takeoverService,
    // Relay pairing: advertise the broker so a phone that can't reach this
    // server directly rendezvous there. The RemoteRelayHost (built below)
    // watches the device table, so minting an active phone makes the server
    // join the room — no callback needed here.
    relaySignalingUrl: config.signalingUrl,
    calendarRepository: calendarRepository,
    calendarAccounts: serverCalendar.accounts,
    calendarRefresh: serverCalendar.sync.syncWorkspace,
    calendarEnsureRange: serverCalendar.sync.ensureRangeLoaded,
    // PR lifecycle (workspace-scoped reads + writes). Publishing resolves a
    // client for the CALLER, so the pull request is opened in their name.
    prLifecycleRepositoryFor: prLifecycleRepositoryForActor,
    // Activity log (workspace-scoped audit trail): the headless server owns the
    // Drift `activity_log` DAO, so it serves `activity.watchForEntity`.
    activityLogReader: activityLogReader,
    // Server-host capabilities: the headless server runs `git` on its own
    // filesystem to inspect + register repos via `repos.addFromPath`. The event
    // bus carries `RepoAdded` (a server-side indexing pipeline can pick it up).
    gitRepoInspector: const GitRepoInspector(),
    // Folder browser for the web add-repo flow: lets a connected client navigate
    // the server's filesystem (scoped to the configured `--repo-roots`, default
    // the OS user's home) and pick a git checkout to register.
    // demo: no host filesystem browsing.
    directoryBrowser: demo != null
        ? null
        : FilesystemDirectoryBrowser(allowedRoots: config.repoRoots),
    // Server-host adapter / model / gh-CLI probing: the headless server links
    // cc_infra, so it probes the agent-runner CLIs installed on ITS machine for
    // a connected client's Settings → Adapters + auth status. `github_cli.probe`
    // redacts the resolved token (never shipped to a client).
    adapterDetection:
        demo?.adapterDetection ??
        const AdapterDetectionRepository(AdapterDetectionService()),
    acpModels: AcpModelRepositoryImpl(
      AcpModelsService(claudeCode: claudeCodeModels),
    ),
    // demo: no app identity to configure.
    providerApps: demo != null ? null : providerApps,
    workspaceGitHubApps: demo != null ? null : workspaceGitHub,
    // demo: no forge credentials exist to read or write.
    forgeConnections: demo != null ? null : forgeCredentials,
    forgeTokens: demo != null ? null : forgeCredentials,
    buildForgePrClient: forgePrClientForRepo,
    buildBotForgePrClient: demo != null ? null : forgeBotPrClientForRepo,
    postConnectReviewComments: demo != null
        ? null
        : ({
            required String workspaceId,
            required Repo repo,
            required String userId,
            required int prNumber,
            required String commitSha,
            required List<GitHubReviewCommentInput> comments,
          }) async {
            try {
              return await githubClients.postReviewCommentsViaConnect(
                workspaceId: workspaceId,
                owner: repo.remoteOwner,
                repo: repo.remoteName,
                prNumber: prNumber,
                commitSha: commitSha,
                actingUserId: userId,
                comments: comments,
              );
            } on GitHubScopeRefused catch (e) {
              throw _githubRefusalFailure(e);
            }
          },
    // Sandbox detection: report THIS host's OS-native sandbox capabilities so a
    // connected web/thin client's Settings → Sandboxing reflects the server.
    // demo: no sandbox probing; nothing is sandboxed because nothing runs.
    sandboxDetector: demo != null ? null : sandboxDetector,
    // Process detection: the server scans ITS OS process table for agent
    // processes (the dashboard's cross-workspace "active processes" matrix) and
    // can stop one by pid. Both ops are fullClient-only + cross-workspace.
    // demo: no host process enumeration.
    processDetection: demo != null
        ? null
        : ProcessDetectionService(
            runLogRepo: agentRunLogRepository,
            agentRepo: agentRepository,
            workspaceRepo: workspaceRepository,
          ),
    // The TERMINALS section's agent commands: walks each running run's process
    // tree (and the in-process harness shells) for one space at a time.
    // demo: nothing runs, so there is nothing to list or stop.
    agentShells: demo != null
        ? null
        : AgentShellProcessService(runLogs: agentRunLogRepository),
    // Run-viewer reads: the NDJSON logs live under the server's data dir, which
    // also bounds what the op may open.
    runLogReader: RunLogReader(dataDir: config.dataDir),
    eventBus: eventBus,
    // PR review over RPC: the detail/diff/comment surface a thin client reads
    // (`pr_review.watch*`) and writes against this host, each call on the
    // CALLER's own forge sign-in ([forgeRegistryForActor]); a caller with no
    // sign-in for that forge is told to sign in.
    forgeProviderRegistryFor: forgeRegistryForActor,
    // The PR-list screen's data: fetched server-side across the linked repos
    // of the bound workspace the caller may see.
    // Shares the poller's fetch adapter so the one-shot op and the live
    // `pr.watchOpenForWorkspace` snapshot are built by the same code path.
    // The op serves whatever GitHub resolved (it persists nothing, so a
    // partial answer cannot overwrite the poller's snapshot — see
    // [OpenPrFetchResult]).
    fetchOpenPrList: (repos, {required workspaceId}) async =>
        (await openPrFetchAdapter.fetchGroups(
          repos,
          workspaceId: workspaceId,
        )).groups,
    // The open-PR poller: `pr.watchOpenForWorkspace` + `pr.refreshOpenForWorkspace`.
    // demo: a poller that never sweeps, so `pr.watchOpenForWorkspace` follows
    // the SEEDED snapshot instead of short-circuiting to a signed-out empty
    // list (a null poller never reads the cache at all).
    openPrPoller: demo?.openPrPoller ?? openPrPoller,
    // The thin client holds no token, so its `login`/avatar resolve here — for
    // the CALLER, on the caller's own credential. Both share one per-user
    // identity cache so `GET /user` and `GET /user/teams` are each fetched once
    // per person, not once per call.
    //
    // Unconditional: both answer null for a user who has not connected GitHub,
    // and the cache re-probes after its cooldown, so a sign-in lands without a
    // restart. Deciding at boot instead pinned "not connected" for the life of
    // the process.
    fetchCurrentGitHubUser: (actingUserId, {required workspaceId}) async =>
        (await githubIdentityForActor(
          actingUserId,
          workspaceId: workspaceId,
        ).user())?.toJson(),
    fetchViewerGitHubTeams: (actingUserId, {required workspaceId}) async =>
        await githubIdentityForActor(
          actingUserId,
          workspaceId: workspaceId,
        ).teams() ??
        const {},
    fetchReviewRequested: _reviewRequestedFetcher(
      identityFor: githubIdentityForActor,
      clientFor: githubClientForActor,
    ),
    // The PR-list "reviewed by me" key set — what drives the inbox's "Waiting
    // for author" section.
    fetchReviewedBy: _reviewedByFetcher(
      identityFor: githubIdentityForActor,
      clientFor: githubClientForActor,
    ),
    // The PR-queue free-text search, parsed + executed server-side.
    fetchPrSearch:
        (repos, query, {required workspaceId, required userId}) async {
          if (!await hasGitHubForActor(userId, workspaceId: workspaceId)) {
            return const [];
          }
          final groups = await GitHubPrSearchAdapter(
            githubClientForActor(userId, workspaceId: workspaceId),
          ).search(query: PrSearchQuery.parse(query), repos: repos);
          return [for (final g in groups) (repo: g.repo, prs: g.prs)];
        },
    // The caller's merged PR history, asked of each repo's own forge under
    // the CALLER's per-forge viewer identity. Fails soft per repo so one
    // inaccessible repo — or one unconnected forge — never sinks the rest.
    fetchMergedHistory: demo != null
        ? demo.mergedByViewer
        : mergedHistory.mergedByViewer,
    // Which linked repos each member may see PRs of, for every
    // workspace-wide PR surface.
    prRepoVisibility: prRepoVisibility,
    // GitHub org members across the workspace's repo owners (deduped by login).
    fetchOrgMembers: (owners, {required workspaceId, required userId}) async {
      final byLogin = <String, Map<String, dynamic>>{};
      if (!await hasGitHubForActor(userId, workspaceId: workspaceId)) {
        return const [];
      }
      for (final org in owners) {
        try {
          final members = await githubClientForActor(
            userId,
            workspaceId: workspaceId,
          ).content.getOrganizationMembers(org);
          for (final m in members) {
            byLogin[m.login] = m.toJson();
          }
        } on Object {
          // skip this org
        }
      }
      return byLogin.values.toList();
    },
    // Bundled GitHub read fetchers for the compose-PR / peek / `#` search / repo
    // permission / profile / pagination surfaces a thin client can no longer
    // fetch itself (it holds no gh token). Each fetcher degrades to empty when
    // its caller/workspace has no credential. Workspace ownership of
    // (owner, repo) is enforced in each op handler before these run.
    // demo: every GitHub read is egress.
    githubRead: demo != null
        ? null
        : (
            prContent: (owner, repo, number, {required workspaceId}) async {
              if (!await hasGitHubForOwner(workspaceId, owner)) {
                return null;
              }
              final gh = await githubClientForOwner(
                workspaceId,
                owner,
              ).pr.getPullRequest(owner, repo, number);
              if (gh == null) {
                return null;
              }
              return (
                body: gh.body,
                bodyHtml: gh.bodyHtml,
                changedFiles: gh.changedFiles,
                commitsCount: gh.commitsCount,
              );
            },
            // A repo-confined search on that repository's own token.
            searchIssues: (owner, repo, query, {required workspaceId}) =>
                githubClients
                    .forRepo(workspaceId, owner, repo)
                    .pr
                    .searchIssues(owner, repo, query),
            // The CALLER's permission, on the CALLER's client. The answer is
            // about one specific human — gating their merge/edit affordances
            // on the boot-time server login reported the wrong person's
            // access to every member.
            repoPermission: (owner, repo, actingUserId, {workspaceId}) async {
              if (actingUserId.isEmpty) {
                return 'none';
              }
              try {
                // GET /repos permissions is what the caller's own sign-in
                // can do on this repository.
                return await githubClientForActor(
                  actingUserId,
                  workspaceId: workspaceId,
                ).content.getAuthenticatedRepoPermission(owner, repo);
              } on Object {
                return 'none';
              }
            },
            // On the ACTING USER's own sign-in, like `github.currentUser`
            // above: the profile query reads `organizations.nodes.teams`,
            // which only a user token may read. Not signed in is no profile.
            // A bot login (`slug[bot]`) answers with its App's public
            // profile (display name, avatar), read on the same sign-in and
            // cached long; an unreadable App is a cached miss and the client
            // keeps showing the slug.
            userProfile: (login, actingUserId, {force = false}) async {
              if (!await hasGitHubForActor(actingUserId)) {
                return null;
              }
              if (isGitHubBotLogin(login)) {
                return githubProfileCache.getAppProfile(
                  actingUserId: actingUserId,
                  login: login,
                  force: force,
                  load: () async => (await githubClientForActor(
                    actingUserId,
                  ).graphql.getUserProfile(login: login))?.toWire(),
                );
              }
              return githubProfileCache.getUserProfile(
                actingUserId: actingUserId,
                login: login,
                force: force,
                load: () async => (await githubClientForActor(
                  actingUserId,
                ).graphql.getUserProfile(login: login))?.toWire(),
              );
            },
            teamProfile: (
              organization,
              slug,
              actingUserId, {
              force = false,
            }) async {
              if (!await hasGitHubForActor(actingUserId)) {
                return null;
              }
              return githubProfileCache.getTeamProfile(
                actingUserId: actingUserId,
                organization: organization,
                slug: slug,
                force: force,
                load: () => githubClientForActor(
                  actingUserId,
                ).graphql.getTeamProfile(
                  organization: organization,
                  slug: slug,
                ),
              );
            },
            // The caller's own sign-in for the bound workspace (its own App's
            // grant when it has one).
            profileActivity: (
              repos,
              logins,
              actingUserId, {
              required workspaceId,
              required targetKey,
              force = false,
            }) async {
              if (!await hasGitHubForActor(
                actingUserId,
                workspaceId: workspaceId,
              )) {
                return GitHubProfileActivity.empty;
              }
              return githubProfileCache.getProfileActivity(
                workspaceId: workspaceId,
                actingUserId: actingUserId,
                targetKey: targetKey,
                visibleRepos: repos,
                force: force,
                load: () => GitHubProfileActivityAdapter(
                  githubClientForActor(
                    actingUserId,
                    workspaceId: workspaceId,
                  ),
                ).fetch(repos: repos, logins: logins),
              );
            },
            openPrPage: (owner, repo, page, {required workspaceId}) async {
              if (!await hasGitHubForOwner(workspaceId, owner)) {
                return (prs: const <PullRequest>[], hasMore: false);
              }
              final result = await githubClientForOwner(
                workspaceId,
                owner,
              ).pr.listOpenPullRequestsPage(owner, repo, page: page);
              return (
                prs: [
                  for (final gh in result.items)
                    pullRequestFromGitHub(gh, repoFullName: '$owner/$repo'),
                ],
                hasMore: result.hasMore,
              );
            },
          ),
    // githubstatus.com summary (token-less; always available). The thin client
    // parses the raw summary with `GitHubServiceStatus.fromSummaryJson`.
    fetchGitHubServiceStatus: () =>
        ServiceStatusService(createHttpClient()).fetchSummaryJson(),
    // status.claude.com summary (token-less; same Statuspage v2 shape). The
    // thin client parses the raw summary with
    // `GitHubServiceStatus.fromSummaryJson`.
    fetchClaudeServiceStatus: () => ServiceStatusService(
      createHttpClient(),
      summaryUrl: claudeStatusSummaryUrl,
    ).fetchSummaryJson(),
    // status.openai.com summary (token-less; same Statuspage v2 shape).
    fetchOpenAIServiceStatus: () => ServiceStatusService(
      createHttpClient(),
      summaryUrl: openaiStatusSummaryUrl,
    ).fetchSummaryJson(),
    // status.moonshot.cn (Kimi) summary (token-less; same Statuspage v2
    // shape).
    fetchKimiServiceStatus: () => ServiceStatusService(
      createHttpClient(),
      summaryUrl: kimiStatusSummaryUrl,
    ).fetchSummaryJson(),
    // Demo readings are fictional. Never collect CLI/harness credentials or
    // call a provider usage endpoint on the public binary.
    collectSubscriptionAccounts: demo == null,
    fetchSubscriptionUsage: demo == null
        ? (accounts, {force = false}) async {
            final claude = await _claudeUsageAccounts(
              store: claudeAccountStore,
            );
            final all = await SubscriptionUsageService(
              httpClient: createHttpClient(),
              fetchClaudeCached: (configDir) =>
                  claudeUsageCache.get(configDir, force: force),
            ).fetchAll(accounts: [...accounts, ...claude]);
            return [for (final u in all) u.toJson()];
          }
        : (accounts, {force = false}) => demo.fetchSubscriptionUsage(),
    // The Claude Code logins this host manages, and the per-account quota the
    // composer picker shows so "which account should this run use?" can be
    // answered on remaining headroom rather than from memory.
    claudeAccounts: demo?.claudeAccounts ?? claudeAccountStore,
    // Prunes a removed credential's id out of every workspace's pools for its
    // lane; see [_accountPoolCredentialsSweep].
    onAccountPoolCredentialsRemoved: demo == null
        ? _accountPoolCredentialsSweep(
            claudeAccounts: claudeAccountStore,
            harnessCreds: harnessCreds,
            crossWorkspace: crossWorkspace,
          )
        : null,
    // An unlinked repository keeps no forge credential in that workspace: its
    // GitHub grants are revoked and its stored bot token deleted.
    onRepoUnlinked: (workspaceId, repo) => forgetUnlinkedRepo(
      workspaceId,
      repo,
      github: githubClients,
      automationTokens: forgeAutomationTokens,
    ),
    fetchClaudeAccountUsage: demo == null
        ? (configDir) async => (await claudeUsageCache.get(configDir)).toJson()
        : demo.fetchClaudeAccountUsage,
    // Generic workspace-scoped cache (the messaging IDE editor-layout persists
    // + restores per conversation here, so layouts are shared across clients).
    editorLayouts: DaoEditorLayoutRepository(workspaceDbs),
    isWorkspaceReadOnly: (id) => workspaceDbs.integrityFailure(id) != null,
    workspaceStorageChanges: storageAlerts.changes,
    // PR/commit link previews on the caller's client; see
    // [_linkPreviewFetchers].
    fetchPrPreview: linkPreviews.pr,
    fetchCommitPreview: linkPreviews.commit,
    // The `mcp.client.*` ops drive the external-MCP client subsystem (list
    // discovered servers, steer the approval posture, reconnect).
    // demo: no external MCP clients.
    mcpClientControl: demo != null ? null : mcpClientControl,
    // The headless server owns its filesystem, so it serves the `fs.*` ops over
    // the workspace on-disk layout rooted at its data dir.
    // demo: removes every fs.* op, writeString included.
    workspaceFilesystem: demo != null ? null : workspaceFilesystem,
    // Agent dispatch + space lifecycle: the headless server now runs agents
    // itself (the dispatch engine is Flutter-free, on libccpty), so the
    // `dispatch.*` ops are LIVE. Streamed replies land on message rows the
    // client already watches via `messaging.watchMessages`.
    messagingDispatch: messagingService,
    personGoalCommand: personCommand,
    steeringQueue: steeringQueueService,
    // Conversation revert/unrevert (undo/redo) with worktree filesystem rollback:
    // this host owns the DB + the conversation's checkouts + the per-turn
    // snapshots, so the closures resolve the worktree and roll it back too.
    conversationRevert:
        ({
          required workspaceId,
          required spaceId,
          required messageId,
          required inclusive,
        }) async {
          final outcome = await conversationCheckpoint.revertTo(
            workspaceId: workspaceId,
            spaceId: spaceId,
            messageId: messageId,
            inclusive: inclusive,
          );
          return (
            affectedMessageIds: outcome.affectedMessageIds,
            filesystemRestored: outcome.filesystemRestored,
          );
        },
    conversationUnrevert: ({required workspaceId, required spaceId}) async =>
        (await conversationCheckpoint.unrevert(
          workspaceId: workspaceId,
          spaceId: spaceId,
        )).affectedMessageIds,
    // A public visitor may not retry or cancel real worktree provisioning.
    retrySpaceProvisioning: demo == null
        ? spaceProvisioningService.provision
        : null,
    cancelSpaceProvisioning: demo == null
        ? spaceProvisioningService.cancel
        : null,
    repoLessSpacesOnly: demo != null,
    spaceControl: spaceControl,
    pipelineAuthoring: pipelineAuthoring,
    pipelineRunControl: pipelineRunControl,
    runControl: runControl,
    // Review-fix agent: dispatch a sandboxed/relay agent server-side, as a
    // real turn in the space's chat. Goes through the messaging path (the only
    // place the `agent_turn` row and the stream processor that fills it live)
    // — see [buildReviewFixDispatch] for why dispatching underneath it left
    // an empty conversation spinning forever.
    reviewDispatch: buildReviewFixDispatch(
      messaging: messagingService,
      conversations: conversationRepository,
    ),
    // Interactive terminal over RPC (libccpty): the `terminal.*` ops run a REAL
    // shell on this host, scoped + ownership-checked per the bound workspace.
    // demo: no PTY on a public demo — the ops vanish from the registry.
    terminalSessions: demo != null ? null : terminalSessions,
    // Enclosures over RPC: the `rig.*` ops open, drive and destroy VMs, and
    // `rig.watchSessions` pushes status. Frames ride `/rig/stream/<id>`.
    // demo: no enclosures: booting VMs for anonymous visitors is not a demo.
    rigs: demo != null ? null : rigService,
    rigAccess: rigAccess,
    // Port visibility + forwarding for enclosed rigs: `rig.ports` /
    // `rig.watchPorts` and the add/remove/expose/domain mutations. The same
    // RigService owns both — the machines and their ports share one lifecycle.
    // demo: ditto — rig port forwarding.
    rigPorts: demo != null ? null : rigService,
    // code-server over RPC: the `codeServer.*` ops spawn/reuse a loopback-bound
    // code-server per conversation worktree, scoped + ownership-checked per the
    // bound workspace; reached through the `/proxy/vscode/<sid>/` reverse proxy.
    // demo: no editor proxy.
    codeServer: demo != null ? null : codeServerSessions,
    // Pipelines + orchestration run headless on a real host: the engine
    // drives the relocated dispatch stack, so `pipeline.*` +
    // `orchestration.approve/cancel` are LIVE.
    // demo: the engine is never exposed, so a saved pipeline cannot be
    // started — by hand, via an event trigger, or through plan/orchestration
    // approve. Pipeline upsert stays (bash steps are refused separately).
    // `orchestration.cancel` stays as a stop valve.
    pipelineEngine: demo != null ? null : pipeline.engine,
    approveOrchestration: demo != null
        ? null
        : (workspaceId, orchestrationId, {approvedByUserId}) =>
              approveOrchestration.approve(
                workspaceId: workspaceId,
                orchestrationId: orchestrationId,
                approvedByUserId: approvedByUserId,
              ),
    cancelOrchestration: (workspaceId, orchestrationId) => cancelOrchestration
        .cancel(workspaceId: workspaceId, orchestrationId: orchestrationId),
    // Plan Studio (PRD 17): revisions, partial approval, plan documents,
    // playbooks, estimates, drift markers — all live on this host (it owns
    // the engine + DB).
    orchestrationRevisionRepository: orchestrationRevisionRepository,
    planDocumentRepository: planDocumentRepository,
    playbookRepository: playbookRepository,
    saveOrchestrationRevision: saveOrchestrationRevision,
    // Work products / artifacts: the client's ONLY path to them (the subsystem
    // was complete server-side and unreachable, so a published artifact could
    // not be rendered). Read-only ops — artifacts are written by the MCP tools.
    workProductRepository: workProductRepo,
    documentService: documentService,
    documentRepository: documentRepository,
    rebacRepository: rebacRepository,
    rebacEngine: rebacEngine,
    approveOrchestrationScoped: demo != null
        ? null
        : (workspaceId, orchestrationId, nodeKeys, {approvedByUserId}) =>
              approveOrchestration.approve(
                workspaceId: workspaceId,
                orchestrationId: orchestrationId,
                approvedNodeKeys: nodeKeys,
                approvedByUserId: approvedByUserId,
              ),
    approveOrchestrationNodes: demo != null
        ? null
        : (workspaceId, orchestrationId, nodeKeys) =>
              approveOrchestration.approveNodes(
                workspaceId: workspaceId,
                orchestrationId: orchestrationId,
                nodeKeys: nodeKeys,
              ),
    planDivergenceMarkers: planDriftService.markers,
    continuePlanNode: demo != null
        ? null
        : (workspaceId, orchestrationId, nodeKey) async {
            final o = await orchestrationRepository.getById(
              workspaceId,
              orchestrationId,
            );
            final runId = o?.pipelineRunId;
            if (o == null || runId == null) {
              throw const NotFoundException(
                'Orchestration not found or not executing',
              );
            }
            await planDriftService.markResumed(
              workspaceId,
              orchestrationId,
              nodeKey,
            );
            await pipeline.engine.resumeStep(
              pipelineRunId: runId,
              stepId: 'sub_$nodeKey',
            );
          },
    estimateOrchestration: planEstimateService.estimateOrchestration,
    estimatePlanDocument: planEstimateService.estimatePlanDocument,
    approvePlanDocument: demo != null ? null : planDocumentApproval.approve,
    runPlaybook: demo != null
        ? null
        : ({
            required String workspaceId,
            required String ticketId,
            required String playbookId,
            required Map<String, String> args,
            String? userId,
          }) async {
            // Reuse the MCP tool's single code path (instantiate → validate →
            // propose). The op adapts its CallResult back to a repo-op payload.
            final result =
                await RunPlaybookTool(
                  playbooks: playbookRepository,
                  propose: proposeOrchestrationTool,
                ).run({
                  'workspace_id': workspaceId,
                  'ticket_id': ticketId,
                  'playbook_id': playbookId,
                  'args': args,
                });
            final text = result.content.isEmpty
                ? ''
                : result.content.first.text;
            if (result.isError) {
              throw ValidationException(text);
            }
            final decoded = jsonDecode(text);
            return decoded is Map<String, dynamic> ? decoded : {'result': text};
          },
    // Review Studio (PRD 18): live cohorts / contract / visual / axis reads +
    // decision gates and the compute + blast-radius closures (host owns the
    // code graph + git + PR fetch).
    reviewCohortRepository: reviewCohortRepository,
    apiContractDiffRepository: apiContractDiffRepository,
    visualDiffRepository: visualDiffRepository,
    reviewAxisResultRepository: reviewAxisResultRepository,
    reviewDependencyDiffRepository: reviewDependencyDiffRepository,
    computeReviewStudio: computeReviewStudioFn,
    reviewBlastRadius: reviewBlastRadiusFn,
    reviewCohortImpact: reviewCohortImpactFn,
    reviewHubStats: _reviewHubStats(reviewRunSnapshotRepository),
    // Every AI-review entry point runs the `pr_review` pipeline through one
    // implementation — see [startPrReview]. The op name and its
    // `{status, space_id, pr_external_id}` shape are kept deliberately: they
    // are a wire contract with connected clients and the `start_ai_review`
    // tool, and renaming an op buys nothing a comment cannot say.
    reviewFindingStatus: reviewFindingStatusService,
    reviewHubStart: demo != null ? null : startPrReview,
    publishReview: _publishReviewAsCaller(reviewPublisherService),
    resolveStudioKey: resolvePrExternalId,
  );

  _bootMark('provisioning the local device');
  // Bootstrap device provisioning: a desktop that SPAWNS this server as a local
  // subprocess passes a one-time device id + PSK via env (it can no longer
  // pre-seed the DB it doesn't open). Provision them as an active paired device
  // so the loopback RPC handshake authenticates. No env → no bootstrap device
  // (a remote server is paired the normal way through the devices UI).
  final bootstrapDeviceId = Platform.environment['CC_BOOTSTRAP_DEVICE_ID'];
  final bootstrapPsk = Platform.environment['CC_BOOTSTRAP_PSK'];
  if (bootstrapDeviceId != null &&
      bootstrapDeviceId.isNotEmpty &&
      bootstrapPsk != null &&
      bootstrapPsk.isNotEmpty) {
    await globalDb.pairedDeviceDao.upsert(
      PairedDevicesTableCompanion(
        id: Value(bootstrapDeviceId),
        // The spawning desktop IS the server owner's machine.
        userId: Value(ownerUserId),
        label: const Value('Desktop (local)'),
        platform: const Value('desktop'),
        pskRef: const Value('file'),
        status: const Value(PairedDeviceStatus.active),
        // Re-provisioned with a fresh PSK on every spawn, so each boot
        // restarts the credential lifetime.
        expiresAt: Value(
          RemotePairingLifecycle.credentialExpiry(DateTime.now()),
        ),
      ),
    );
    await secrets.writePsk(bootstrapDeviceId, bootstrapPsk);
    CcHostLog.info(
      'cc_server: provisioned bootstrap device $bootstrapDeviceId',
    );
  }

  // The default workspace bound to a new session (first workspace, if any).
  // Membership-scoped picker: a user sees only workspaces they belong to.
  Future<List<RemoteWorkspaceSummary>> listWorkspaces(String userId) async {
    final memberships = await membershipRepository.getForUser(userId);
    final memberOf = {for (final m in memberships) m.workspaceId};
    final rows = await globalDb.workspaceRegistryDao.getAll();
    return [
      for (final w in rows)
        if (memberOf.contains(w.id)) (id: w.id, name: w.name),
    ];
  }

  // Registry existence gate for `repo/call` + `sub/subscribe`: unknown ids
  // refused BEFORE opening a workspace DB (open CREATES the file → ghost dbs).
  //
  // Positives memoized one minute (gate runs on every call/subscribe).
  // Negatives not cached — new workspaces must be reachable immediately.
  // Positive TTL: a deleted workspace may pass for up to `_workspaceExistsTtl`;
  // safe because its file already exists (no ghost) and the role gate is exact.
  const workspaceExistsTtl = Duration(minutes: 1);
  final knownWorkspaceIds = <String, DateTime>{};
  Future<bool> workspaceExists(String workspaceId) async {
    final seenAt = knownWorkspaceIds[workspaceId];
    final now = DateTime.now();
    if (seenAt != null && now.difference(seenAt) < workspaceExistsTtl) {
      return true;
    }
    final exists =
        await globalDb.workspaceRegistryDao.getById(workspaceId) != null;
    if (exists) {
      knownWorkspaceIds[workspaceId] = now;
    } else {
      knownWorkspaceIds.remove(workspaceId);
    }
    return exists;
  }

  // The audit trail's WRITE path. `activity_log` had a table, a DAO, a
  // retention sweep and a read path (`activityLogReader`, serving the client's
  // entity timeline) — and no writer: `ActivityLogPersister` existed but was
  // never constructed, so the timeline read an always-empty table. Wired here,
  // behind the same registry gate as every other workspace-scoped write so a
  // late event from a deleted workspace cannot materialize a ghost database.
  final activityLogPersister = ActivityLogPersister(
    eventBus: eventBus,
    dbs: workspaceDbs,
    workspaceExists: workspaceExists,
  )..start();

  final initialWorkspaces = await _bootStep(
    'listing workspaces',
    () => listWorkspaces(ownerUserId),
  );

  // Decoded on first audited call that carries an IP (the embedded RIR table
  // is gzip+base64 — building it eagerly would tax every boot for a table
  // most headless runs never query).
  GeoIpLookup? geoIpLookup;
  // The membership chokepoint resolver, shared by the `repo/call` dispatcher,
  // the per-session `tools/call` + subscription gates and the event
  // forwarders: every surface resolves the SAME membership truth.
  // Custom (subtractive) roles: a member's stored role is either a preset
  // wire name or `custom:<id>`. The membership repository resolves the wire
  // value to its base preset (so every existing role gate keeps working
  // unchanged); this resolver additionally loads the custom row so the
  // permission resolver can subtract what the role denies.
  Future<RoleDefinition?> resolveRoleDefinition(
    String workspaceId,
    String userId,
  ) async {
    final member = await membershipRepository.getMember(workspaceId, userId);
    if (member == null) {
      return null;
    }
    final customId = RoleDefinition.customIdOf(member.roleWire);
    if (customId == null) {
      return RoleDefinition.preset(member.role);
    }
    final custom = await workspaceRoleRepository.byId(workspaceId, customId);
    // A member holding a role that no longer exists falls back to the base
    // preset the membership row resolved to — never to something broader.
    return custom ?? RoleDefinition.preset(member.role);
  }

  // Every lane resolves the member's EFFECTIVE base preset. A custom role
  // stores `custom:<id>`, which `WorkspaceRole.fromWire` reads as null (and
  // the mapper floors to guest), so without this a custom-role member would
  // be treated as a guest on the subscription / tools-call / event lanes.
  // Those lanes see the base preset; only `repo/call` additionally applies
  // the role's subtractions, because a custom role can never grant MORE than
  // its base.
  Future<WorkspaceRole?> resolveRole(String workspaceId, String userId) async =>
      (await resolveRoleDefinition(workspaceId, userId))?.basePreset;

  final repoOps = RepoOpDispatcher(
    // demo: the name allowlist, applied by REBUILDING the registry — a refused
    // op is genuinely absent, so `lookup` returns null and the dispatcher
    // answers `opUnknown` exactly as for an op that was never wired.
    registry: demo?.profile.lockdown(catalog.ops) ?? catalog.ops,
    mapException: mapAppExceptionToRpc,
    // Failure log lines never carry a storage error's bound values.
    describeError: describeErrorForLog,
    workspaceExists: workspaceExists,
    isWorkspaceReadOnly: (id) => workspaceDbs.integrityFailure(id) != null,
    // The `ServerAuthority.serverOwner` gate: the recorded server owner.
    resolveServerOwner: isServerOwner,
    // `RepoOpKind.destructive` asks the operator before it applies. This was
    // never wired, and the dispatcher denies a destructive op when it is
    // absent — so the tier was not merely unused, the two ops that DID
    // declare it (`skills.uninstall`, `pr_lifecycle.delete`) were refused on
    // every call. Routed through the same fail-closed registry the guardrail
    // prompts use, so a headless server with nobody connected still denies.
    confirm: (op, args) {
      final target = switch (op.name) {
        'skills.uninstall' => args['skill_slug'],
        'pr_lifecycle.delete' => args['id'],
        'chat.disconnect' => args['provider'],
        'evals.deleteSuite' => args['suite_id'],
        'fleet.revokeWorker' || 'fleet.removeWorker' => args['worker_id'],
        _ => null,
      };
      final named = target is String && target.trim().isNotEmpty
          ? ' "$target"'
          : '';
      final (intent, effect) = switch (op.name) {
        'skills.uninstall' => (
          'uninstall skill$named',
          'The skill will no longer be available in this workspace.',
        ),
        'pr_lifecycle.delete' => (
          'delete pull request record$named',
          'This removes the saved pull request record from this workspace.',
        ),
        'chat.disconnect' => (
          'disconnect chat provider$named',
          'The provider connection and its stored credentials will be removed.',
        ),
        'evals.deleteSuite' => (
          'delete evaluation suite$named',
          'This removes the saved evaluation suite.',
        ),
        'fleet.revokeWorker' => (
          'revoke worker$named',
          'This revokes the worker’s authorization.',
        ),
        'fleet.removeWorker' => (
          'remove worker$named',
          'This removes the worker from the fleet.',
        ),
        _ => (
          'perform a destructive operation',
          'This operation changes or removes stored data.',
        ),
      };
      // Built by hand and offers no "Approve for 8 hours" on purpose: it
      // confirms one irreversible operation a person started, so there is
      // nothing for a standing approval to stand on.
      return confirmationPort.requestApproval(
        ConfirmationRequest(
          spaceId: (args['space_id'] as String?) ?? '',
          workspaceId: args['workspace_id'] as String?,
          title: 'Would you like to $intent?',
          detail: '$effect This cannot be undone from the app.',
          severity: ConfirmationSeverity.destructive,
          kind: ConfirmationKind.capabilityEscalation,
        ),
      );
    },
    // The human lane's half of the tamper-evident audit spine: every
    // authorization verdict, refusals included (which `user_activity`, a
    // successes-only timeline, has never recorded).
    recordGuardDecision:
        ({
          required String workspaceId,
          required String userId,
          required String deviceId,
          required String opName,
          required String permission,
          required bool allowed,
          required String sourceScope,
          String? reason,
          String? ruleId,
          String? ip,
          String? correlationId,
          List<String> actionClasses = const [],
        }) {
          unawaited(
            guardDecisionRepository
                .append(
                  GuardDecision(
                    id: const Uuid().v4(),
                    workspaceId: workspaceId,
                    occurredAt: DateTime.now(),
                    actorType: 'user',
                    actorId: userId,
                    deviceId: deviceId,
                    ip: ip,
                    surface: GuardSurface.repoRpc,
                    actionName: opName,
                    permission: permission,
                    actionClasses: actionClasses,
                    decision: allowed
                        ? ActionDecision.allow
                        : ActionDecision.deny,
                    sourceScope: sourceScope,
                    constraintSummary: reason,
                    ruleId: ruleId,
                    correlationId: correlationId,
                  ),
                )
                .catchError(_onGuardAuditAppendError),
          );
        },
    // The membership chokepoint: every workspace-scoped op resolves the
    // caller's role (non-members are refused; viewers/guests are read-only)
    // and code-bearing ops additionally check the per-repo grant.
    resolveRole: resolveRole,
    resolveRoleDefinition: resolveRoleDefinition,
    resolveRepoGrant: (workspaceId, userId, repoId) async =>
        (await membershipRepository.getRepoGrants(
          workspaceId,
          userId,
        ))[repoId] ??
        RepoGrantLevel.none,
    // Code follows the caller's own forge access on top of the grant.
    requireForgeRead: (workspaceId, userId, repoId) =>
        repoForgeRead(workspaceId: workspaceId, userId: userId, repoId: repoId),
    // Audit backbone: every successful mutating op appends who did what,
    // from where. The GeoIP table is decoded lazily on the first audited
    // call that actually carries an IP — never on the boot path.
    recordActivity:
        ({
          required String workspaceId,
          required String userId,
          required String deviceId,
          required String action,
          String? targetType,
          String? targetId,
          String? ip,
          Map<String, Object?>? details,
        }) => userActivityRepository.append(
          UserActivityEntry(
            id: const Uuid().v4(),
            workspaceId: workspaceId,
            userId: userId,
            deviceId: deviceId,
            action: action,
            targetType: targetType,
            targetId: targetId,
            ip: ip,
            countryCode: ip == null
                ? null
                : (geoIpLookup ??= GeoIpLookup()).countryCodeFor(ip),
            details: details,
            createdAt: DateTime.now(),
          ),
        ),
    // The server-scope trail: install-wide mutating ops belong to no
    // workspace, so `user_activity` cannot hold them. Argument names only.
    recordServerAudit:
        ({
          required String userId,
          required String deviceId,
          required String op,
          required List<String> argNames,
          required String outcome,
          String? ip,
        }) => serverAuditRepository.append(
          ServerAuditEntry(
            id: const Uuid().v4(),
            userId: userId,
            deviceId: deviceId,
            ip: ip,
            op: op,
            argNames: argNames,
            outcome: AuditOutcome.values.byName(outcome),
            createdAt: DateTime.now(),
          ),
        ),
    // Universal idempotency ledger (PRD 19 §3): a mutating call carrying a
    // logical-action key is deduped here before its handler runs.
    writeLedger: DaoWriteLedger(workspaceDbs),
    // Unified action guardrails (PRD 24 §3): the SAME guard the MCP dispatcher
    // uses now gates the operator's own repo-RPC clicks by declared effect class.
    actionGuard: actionGuard,
  );
  // In-process TLS when a cert + key are configured (a public bind otherwise
  // needs it). A real deployment behind a TLS-terminating reverse proxy leaves
  // these unset and opts into a plaintext non-loopback bind via `--insecure`.
  SecurityContext? securityContext;
  if (config.tlsConfigured) {
    securityContext = SecurityContext()
      ..useCertificateChain(config.tlsCertPath)
      ..usePrivateKey(config.tlsKeyPath);
    CcHostLog.info(
      'cc_server: TLS enabled '
      '(cert ${printableText(config.tlsCertPath, max: 1024)})',
    );
  }

  // Inbound signed webhooks → pipeline runs. The token in `/webhooks/<token>`
  // resolves the trigger (and its workspace); the HMAC signature is verified
  // against that token, duplicates are dropped and the delivery is logged.
  final webhookDeliveryService = WebhookDeliveryService(
    triggerRepository: pipelineTriggerRepository,
    deliveryRepository: WebhookDeliveryRepositoryImpl(workspaceDbs),
    startRun:
        ({
          required String pipelineId,
          required String workspaceId,
          String? triggerEventType,
          Map<String, dynamic>? triggerPayload,
          String? dedupKey,
          Set<String> armedByUserIds = const {},
        }) => pipeline.engine.start(
          pipelineId,
          workspaceId: workspaceId,
          triggerEventType: triggerEventType,
          triggerPayload: triggerPayload,
          dedupKey: dedupKey,
          armedByUserIds: armedByUserIds,
        ),
  );

  // Control Center tickets are primary; enabled vendor connections mirror local
  // changes out (the coordinator pushes on ticket events) and pull vendor
  // changes back in (the webhook handler). GitHub Issues ride one-repository
  // tokens, Linear the workspace's app actor (or the LINEAR_API_KEY service
  // key), Jira JIRA_BASE_URL + JIRA_EMAIL + JIRA_API_TOKEN. Per-workspace, per-
  // vendor connections live in `ticket_sync_configs`.
  final env = serverEnv;
  // Each vendor client resolves its credential PER REQUEST, so a sign-in or a
  // key pasted in Settings applies on the next sync rather than after a
  // restart.
  HttpRequest withAuthHeader(HttpRequest request, String name, String value) =>
      request.copyWith(
        headers: (request.headers ?? HttpHeaders.empty).copyWithRaw(
          name: name,
          value: value,
        ),
      );
  final jiraEmail = env['JIRA_EMAIL'] ?? '';
  final jiraToken = env['JIRA_API_TOKEN'] ?? '';
  final jiraSyncHttpClient = createHttpClient(
    baseUrl: env['JIRA_BASE_URL'] ?? '',
    interceptors: [
      if (jiraEmail.isNotEmpty && jiraToken.isNotEmpty)
        SimpleInterceptor(
          beforeRequest: (request) async {
            final basic = base64Encode(utf8.encode('$jiraEmail:$jiraToken'));
            return Interceptor.next(
              withAuthHeader(request, 'Authorization', 'Basic $basic'),
            );
          },
        ),
    ],
  );
  final clickupToken = env['CLICKUP_API_TOKEN'] ?? '';
  final clickupSyncHttpClient = createHttpClient(
    baseUrl: 'https://api.clickup.com',
    interceptors: [
      // ClickUp personal tokens go in the Authorization header verbatim (no
      // `Bearer` prefix).
      if (clickupToken.isNotEmpty)
        SimpleInterceptor(
          beforeRequest: (request) async => Interceptor.next(
            withAuthHeader(request, 'Authorization', clickupToken),
          ),
        ),
    ],
  );
  final ticketSyncConfigRepository = DaoTicketSyncConfigRepository(
    workspaceDbs,
    webhookSecrets,
  );
  final ticketSyncEngine = TicketSyncEngine(
    adapters: [
      // Each workspace syncs as its own Linear app actor (or the server's
      // service API key), never as a person.
      LinearTicketSyncAdapter(linearClients.appHttp),
      GitHubIssuesTicketSyncAdapter.resolving(
        ({required String workspaceId, required String owner}) async =>
            githubHttpClientForOwner(workspaceId, owner),
      ),
      JiraTicketSyncAdapter(jiraSyncHttpClient),
      ClickUpTicketSyncAdapter(clickupSyncHttpClient),
    ],
    repository: ticketRepository,
    configRepository: ticketSyncConfigRepository,
    linkRepository: DaoTicketSyncLinkRepository(workspaceDbs),
    logRepository: DaoTicketSyncLogRepository(workspaceDbs),
  );
  // §188: bind the deferred ref the catalog's `ticket_sync.syncNow` op reads.
  ticketSyncEngineRef = ticketSyncEngine;
  // Pushes local ticket changes out to every enabled vendor (event-driven).
  final multiVendorTicketSyncCoordinator = MultiVendorTicketSyncCoordinator(
    eventBus: eventBus,
    engine: ticketSyncEngine,
    repository: ticketRepository,
  )..start();
  // Inbound vendor webhooks → CC tickets, behind HMAC verification.
  final ticketSyncWebhookHandler = TicketSyncWebhookHandler(
    engine: ticketSyncEngine,
    configRepository: ticketSyncConfigRepository,
  );

  // One pool across every transport: a user's direct-WSS, web and relayed
  // phone sessions all draw from the same rate budget.
  final rateLimiterPool = RemoteRateLimiterPool();

  // Pre-auth invite redemption (`POST /invites/redeem`): validates the one-
  // time code, JIT-provisions the user + membership + repo grants, then mints
  // the redeemer's first device credential so the new client can immediately
  // authenticate over the normal PSK handshake.
  // `remoteIp` is supplied by the route for redeemers that apply a per-address
  // cap (the demo does). The real invite path does not need it: an invite code
  // is single-use, so one address cannot accumulate sessions with it.
  Future<Map<String, dynamic>> redeemInvite(
    Map<String, dynamic> body, {
    String? remoteIp,
  }) async {
    final code = body['code'];
    if (code is! String || code.isEmpty) {
      throw const AuthException('Invite is invalid or expired');
    }
    final redeemed = await inviteService.redeem(
      code: code,
      handle: body['handle'] as String?,
      displayName: body['display_name'] as String?,
      email: body['email'] as String?,
    );
    final platform = switch (body['platform']) {
      final String p when p.isNotEmpty => p,
      _ => 'web',
    };
    final deviceId = const Uuid().v4();
    final psk = RemoteControlCrypto.generatePsk();
    await globalDb.pairedDeviceDao.upsert(
      PairedDevicesTableCompanion(
        id: Value(deviceId),
        userId: Value(redeemed.user.id),
        landingWorkspaceId: Value(redeemed.invite.workspaceId),
        label: Value(switch (body['device_label']) {
          final String l when l.isNotEmpty => l,
          _ => '${redeemed.user.displayName} ($platform)',
        }),
        platform: Value(platform),
        pskRef: const Value('file'),
        status: const Value(PairedDeviceStatus.active),
        expiresAt: Value(
          DateTime.now().add(RemotePairingLifecycle.credentialLifetime),
        ),
      ),
    );
    await secrets.writePsk(deviceId, psk);
    return {
      'device_id': deviceId,
      'psk': psk,
      'workspace_id': redeemed.invite.workspaceId,
      'role': redeemed.member.role.wireName,
      'user': UserDto(
        id: redeemed.user.id,
        handle: redeemed.user.handle,
        displayName: redeemed.user.displayName,
        email: redeemed.user.email,
      ).toJson(),
      if (config.publicUrl.isNotEmpty) 'server_url': config.publicUrl,
      // The full connection descriptor (every reachable path + the identity
      // fingerprint the new client pins) so a redeemed invite works over any
      // topology — LAN box and VPS alike (PRD 15 §6).
      'descriptor': (await descriptorService.describe()).toJson(),
      'signaling_url': config.signalingUrl,
      'room': serverIdentity.relayRoom,
    };
  }

  _bootMark('building the RPC server');
  final canViewNotification = _notificationViewCheck(notificationDelivery);

  final server = LocalRpcServer(
    // Install session policy (max age / idle timeout), enforced at the
    // device-credential check every authenticated lane funnels through.
    sessionPolicy: ssoSettings.sessionPolicy,
    dispatcher: mcpDispatcher,
    devicesDao: globalDb.pairedDeviceDao,
    secrets: secrets,
    workspaceExists: workspaceExists,
    resolveRole: resolveRole,
    canViewNotification: canViewNotification,
    toolIsMutating: (name) =>
        mcpRegistry.resolve(name, view: McpToolView.shared)?.isMutating,
    eventBus: eventBus,
    workspaceResolver: listWorkspaces,
    repoOps: repoOps,
    // demo: the watch lane gets the same lockdown as the op lane — an
    // unreviewed watch query must be as unreachable as an unclassified op.
    watchQueries: demo?.profile.lockdownWatch(catalog.watch) ?? catalog.watch,
    // demo: claims a warm, pre-seeded workspace and returns the SAME envelope
    // shape, so the web client's existing auto-redeem path needs no changes.
    inviteRedeemer: demo != null ? demo.redeemVisitor : redeemInvite,
    invitePskResolver: demo == null
        ? inviteService.resolveInvitePsk
        : (routeId) async {
            // A configured 256-bit demo invitation can use the same
            // invite-authenticated Noise path; weak public demo codes instead
            // use the client-held sealed HTTP bootstrap.
            final String hash;
            try {
              hash = InvitePairingProof.codeHash(demoLimits!.inviteCode);
            } on FormatException {
              return null;
            }
            return routeId == InvitePairingProof.routeIdFromHash(hash)
                ? InvitePairingProof.pskFromHash(hash)
                : null;
          },
    // demo: the newsfeed reads REAL feeds, and a feed without its images is a
    // wall of grey placeholders — the one surface a screenshot is taken of.
    // Keeping the proxy is safe here because every protection it has applies
    // to a visitor exactly as to an operator: the target is signed against the
    // device PSK, `isBlockedProxyTarget` + `resolvesToBlockedAddress` refuse
    // loopback / link-local / cloud-metadata / RFC-1918 on the request AND on
    // every redirect hop, and `mediaCredential` is null below, so a demo fetch
    // carries no bearer token to leak. What it does NOT bound is size, so the
    // demo takes a tighter cap: a public host has no business relaying 96 MB
    // videos on behalf of anonymous visitors.
    mediaProxyEnabled: true,
    mediaProxyMaxBytes: demo == null ? null : 8 * 1024 * 1024,
    isDemo: demo != null,
    // demo: the documented topology puts a TLS-terminating edge in front
    // (Render/Fly forward plaintext), so without XFF every visitor
    // shares the proxy's address and a per-IP cap bounds the whole
    // deployment, not an address. Used for shaping only — never for
    // authorization.
    trustProxy: demo != null,
    // Private PR attachments: the client holds no forge token any more, so the
    // proxy fetches them as the VIEWER, with their sign-in in effect in the
    // workspace they view. demo: no outbound media fetches, no credential.
    mediaCredential: demo != null
        ? null
        : (userId, target, workspaceId) => _githubMediaCredential(
            forgeCredentials,
            userId,
            target,
            workspaceId,
          ),
    // demo: no SSO on a public demo.
    oidc: demo != null ? null : oidcService,
    providerOAuth: demo != null ? null : providerSignIn,
    mcpOAuth: demo != null ? null : workspaceMcpServers.authorizations,
    // demo: no GitHub App to create, no Connect to host.
    githubManifest: demo != null ? null : githubManifest,
    connectHost: demo != null ? null : embeddedConnect,
    // demo: no SSO on a public demo.
    saml: demo != null ? null : samlService,
    // demo: no directory provisioning.
    scim: demo != null ? null : scimService,
    webClientUrl: config.webClientUrl,
    authProviders: ssoSettings.authProviders,
    manualPairingEnabled: ssoSettings.isPairingEnabled,
    identity: serverIdentity,
    rateLimiters: rateLimiterPool,
    // Persistent `/proxy/media` disk cache: avatars/favicons/feed images stop
    // costing an upstream round trip on every repeat render (see MediaCache).
    mediaCacheDir: p.join(config.dataDir, 'media_cache'),
    // Font variants, cached separately so image churn cannot evict the few
    // files the UI is actively rendering with.
    fontCacheDir: p.join(config.dataDir, 'font_cache'),
    // demo: the client falls back to its bundled fonts.
    fontFile: demo != null ? null : fontCatalog.resolveFileUrl,
    // demo: nothing inbound from a forge.
    webhookHandler: demo != null
        ? null
        : ({
            required String token,
            required Map<String, String> headers,
            required String body,
          }) async {
            final result = await webhookDeliveryService.handle(
              token: token,
              headers: headers,
              body: body,
            );
            return (status: result.statusCode, body: result.body);
          },
    // demo: nothing inbound from a ticket vendor.
    ticketWebhookHandler: demo != null
        ? null
        : ({
            required String vendor,
            required String? workspaceId,
            required Map<String, String> headers,
            required String body,
          }) async {
            final result = await ticketSyncWebhookHandler.handle(
              vendor: vendor,
              workspaceId: workspaceId,
              headers: headers,
              body: body,
            );
            return (status: result.statusCode, body: result.body);
          },
    // Serves a recorded meeting's mixed audio over `/meeting/audio` for thin-
    // client playback. Resolves the file only for a meeting that belongs to the
    // signed workspace (getById is workspace-scoped) and assembles `mixed.wav`
    // on demand if the summary pipeline hasn't yet.
    meetingAudio: ({required workspaceId, required meetingId}) async {
      final meeting = await meetingRepository.getById(workspaceId, meetingId);
      final dir = meeting?.audioPath;
      if (meeting == null || dir == null || dir.isEmpty) {
        return null;
      }
      final clip = await loadMeetingAudioClip(
        MeetingAudioRequest(audioDirPath: dir),
      );
      if (clip == null) {
        return null;
      }
      final file = File(clip.playablePath);
      if (!file.existsSync()) {
        return null;
      }
      await fileCatalog.recordArtifact(
        workspaceId: workspaceId,
        name: 'mixed.wav',
        path: file.path,
        mediaType: 'audio/wav',
        bytes: await file.length(),
      );
      return file;
    },
    // Serves a workspace's persisted logo over `/workspace/logo` for thin-
    // clients. Resolves the file only for the signed workspace (getById is
    // id-scoped), so a foreign workspace is simply not found → 404.
    workspaceLogo: ({required workspaceId}) async {
      final ws = await workspaceRepository.getById(workspaceId);
      final path = ws?.logoPath;
      if (path == null ||
          !isWorkspaceLogoPath(
            workspaceDirPath(config.dataDir, workspaceId),
            path,
          )) {
        return null;
      }
      final file = File(path);
      return file.existsSync() ? file : null;
    },
    // Serves a stored tool-result image over `/blob` — the screenshot an agent
    // took, resolved from the workspace's own blob directory. The route has
    // already verified the device signature AND the caller's membership of
    // this workspace before this runs.
    blob: ({required workspaceId, required hash}) async {
      final file = blobStore.fileFor(workspaceId, hash);
      if (file == null) {
        return null;
      }
      return (
        file: file,
        contentType: await blobStore.mediaTypeFor(workspaceId, hash),
      );
    },
    // The write half of the same lane: a screenshot a human attached in the
    // composer. It arrives over HTTP because the RPC socket refuses a frame
    // this size — see [BlobWriter].
    blobPut:
        ({
          required workspaceId,
          required uploaderUserId,
          required name,
          required bytes,
          required mediaType,
        }) async {
          return blobStore.putUpload(
            workspaceId,
            Uint8List.fromList(bytes),
            mediaType: mediaType,
            register: (stored, ownedBytes) async {
              final file = await fileCatalog.createUpload(
                workspaceId: workspaceId,
                uploaderUserId: uploaderUserId,
                name: name,
                path: stored.ref,
                mediaType: stored.mediaType,
                bytes: stored.bytes,
                ownedBytes: ownedBytes,
              );
              return (
                ref: stored.ref,
                bytes: stored.bytes,
                mediaType: stored.mediaType,
                fileId: file.id,
              );
            },
          );
        },
    // The byte half of the backup surface. `workspace.export` returns a PATH
    // and `workspace.import` takes one, which is a complete answer only when
    // the server is the operator's own machine; these three carry the bytes
    // instead, so a backup can be collected onto — and restored from — the
    // device the person is actually sitting at. All null on a demo, because
    // the service they hang off is.
    //
    // Every route re-checks the role itself: the RPC gate never runs for an
    // HTTP request, so "export is admin, import is owner" has to be stated
    // twice or it is enforced once.
    backupExport: databaseBackupService == null
        ? null
        : ({required workspaceId}) async {
            // The same `VACUUM INTO` the export op performs. The route deletes
            // the file after streaming it — see [BackupExportWriter].
            final path = await databaseBackupService.exportWorkspace(
              workspaceId,
            );
            final file = File(path);
            return file.existsSync() ? file : null;
          },
    backupSnapshotArchive: snapshotArchiveWriter(
      databaseBackupService,
      stagingDir: backupTransferStagingDir,
    ),
    backupStoredFile: storedBackupReader(databaseBackupService),
    backupRestore: databaseBackupService == null
        ? null
        : ({
            required workspaceId,
            required sourcePath,
            required importedBy,
          }) async {
            await databaseBackupService.importWorkspace(
              workspaceId: workspaceId,
              sourcePath: sourcePath,
              importedBy: importedBy,
            );
          },
    backupUploadDir: demo != null ? null : backupTransferStagingDir,
    // Who may download a snapshot: it holds every workspace on the install, so
    // a role in one of them authorizes nothing here.
    isServerOwner: (userId) async => userId == ownerUserId,
    // Streams the server-generated soundscape audio over `/soundscape/*`. The
    // hub keys sessions by `(workspaceId, mood)` and shares one generative
    // session across all listeners; the signed URL (`soundscape:<ws>/<mood>`)
    // is verified by the route before these run.
    // Opens a rig's watch lane for `/rig/stream/<id>`; the route checks the
    // signed target, membership and [rigAccess] first. demo: no enclosures.
    rigStream: demo != null ? null : _rigStreamResolver(rigService),
    rigAudioInput: demo != null ? null : rigService.sendAudioInput,
    // The rig clipboard and file lanes (`/rig/clipboard/<id>`,
    // `/rig/files/<id>`). The service IS the port, and the routes verify the
    // signed target plus workspace membership before touching it; every
    // operation then passes the same take-over chokepoint `rig.act` does.
    // demo: no enclosures.
    rigTransfer: demo != null ? null : rigService,
    rigAccess: rigAccess,
    soundscapeStream: soundscapeHub.streamFor,
    soundscapePlaylist: soundscapeHub.playlistFor,
    soundscapeSegment: soundscapeHub.segmentFor,
    // Authorizes each `/proxy/vscode/<sid>/` request against a live code-server
    // session (capability authz): unknown / expired / foreign-workspace → 403.
    // demo: no editor proxy.
    codeServerLookup: demo != null ? null : codeServerSessions.lookup,
    codeServerBridgeAllowed: demo != null
        ? null
        : codeServerSessions.lookupBridge,
    // /healthz's `codeGraph` block: whether background indexing is watching /
    // indexing / has runs pending. Pure in-memory snapshot, safe to expose —
    // counts only, no paths or workspace data.
    readOnlyWorkspaceCount: () => workspaceDbs.integrityFailures.length,
    codeGraphStatus: () {
      final s = codeGraphWatch.status;
      return {
        'watching': s.watching,
        'indexing': s.indexing,
        'pending': s.pending,
      };
    },
    // Receives the bridge extension's in-editor open-file reports (POSTed to
    // `/proxy/vscode/<sid>/__cc_open__`) and fans them out to the subscribed
    // client so navigating the editor opens a NEW app tab instead of swapping
    // the current one.
    // demo: no editor proxy.
    codeServerReport: demo != null
        ? null
        : (sid, absPath, line, windowId) => codeServerSessions.reportOpen(
            sessionId: sid,
            absPath: absPath,
            line: line,
            windowId: windowId,
          ),
    // Receives the bridge extension's dirty-state reports (same endpoint,
    // `{type:'dirty'}`) and fans them out so the app can toggle the per-tab
    // unsaved-changes dot.
    // demo: no editor proxy.
    codeServerReportDirty: demo != null
        ? null
        : (sid, absPath, dirty) => codeServerSessions.reportDirty(
            sessionId: sid,
            absPath: absPath,
            dirty: dirty,
          ),
    // Serves the reverse command SSE stream (`/__cc_commands__`) the bridge
    // extension subscribes to for Save-on-close and future editor commands.
    // demo: no editor proxy.
    codeServerCommandStream: demo != null
        ? null
        : codeServerSessions.commandStream,
    address: config.bindAddress,
    port: config.port,
    securityContext: securityContext,
    // Permit a plaintext non-loopback bind only when explicitly opted in AND no
    // in-process TLS is configured (TLS always wins). The standard container
    // topology: a TLS-terminating proxy fronts cc_server on a private network.
    allowInsecureBind: config.allowInsecure && securityContext == null,
    allowedOrigins: config.allowedOrigins,
  );

  // Mount the MCP surface on the main listener (single-port topology): the
  // control routes `/mcp` + `/sse` through it from here on. When the listener
  // terminates TLS in-process, start() also binds a plaintext loopback
  // companion for server-spawned agent CLIs.
  // demo: never attach. Without a main server the control cannot mount its
  // handler at all, so `/mcp` + `/sse` 404 even if something later asked it to
  // start — belt over the `startIfEnabled` guard below.
  if (demo == null) {
    mcpControl.attachMainServer(server);
  }

  await _bootStep('starting RPC server', server.start);
  // Records a restart left running, once this server holds its port.
  codeMode.sweepOrphans(announce: _announce);

  // The descriptor advertises the ACTUAL bound port (differs from config
  // under `--port 0`, the desktop's ephemeral-port spawn).
  descriptorService.boundPort = server.boundPort;

  // The editor bridge is server-internal IPC, not the public RPC listener.
  codeServerSessions.resolveBridgeBase = () => server.codeServerBridgeBase;

  _scheduleWarmUps(
    afterReady: afterReady,
    isDemo: demo != null,
    dataDir: config.dataDir,
    hasMeetingTranscriber: meetingTranscriber != null,
    inferenceLibPath: inferenceLibPath,
    codeServerSessions: codeServerSessions,
    claudeCodeModels: claudeCodeModels,
    embeddingModelControl: embeddingModelControl,
    diarizationModelControl: diarizationModelControl,
    voiceModelControl: voiceModelControl,
  );

  // cc_server OWNS one N-way signaling room: it joins the broker as the room
  // owner, publishes the admission-hash set derived from every active paired
  // device and serves an authenticated RPC session per relayed client
  // (desktop, web, or phone) over the Noise-secured relay —
  // guaranteed fallback when no direct path exists. Watching the device
  // table covers startup, mint and revoke uniformly (revocation evicts the
  // live broker connection too).
  final relayHost = RemoteRelayHost(
    signalingUrl: config.signalingUrl,
    identity: serverIdentity,
    dispatcher: mcpDispatcher,
    workspaceExists: workspaceExists,
    resolveRole: resolveRole,
    canViewNotification: canViewNotification,
    toolIsMutating: (name) =>
        mcpRegistry.resolve(name, view: McpToolView.shared)?.isMutating,
    devicesDao: globalDb.pairedDeviceDao,
    secrets: secrets,
    sessionPolicy: ssoSettings.sessionPolicy,
    eventBus: eventBus,
    workspaceResolver: listWorkspaces,
    repoOps: repoOps,
    // demo: the watch lane gets the same lockdown as the op lane — an
    // unreviewed watch query must be as unreachable as an unclassified op.
    watchQueries: demo?.profile.lockdownWatch(catalog.watch) ?? catalog.watch,
    rateLimiters: rateLimiterPool,
    attachResources: server.attachResourceSession,
  );
  // `cc_server pair` writes the device row from its OWN process, and drift's
  // update notifications are in-process only — so `watchAll()` above (and the
  // clients' `pairing.watchOwn`) would not fire for it, leaving the device
  // unadmitted to the relay room and invisible in the device list until the
  // next boot. This re-reads the registry and republishes a change, which is
  // what makes pairing from the CLI work against a RUNNING server.
  final pairedDeviceWatch = PairedDeviceRegistryWatch(global: globalDb);
  unawaited(() async {
    try {
      await pairedDeviceWatch.start();
    } on Object catch (e) {
      CcHostLog.warning('cc_server: paired-device registry watch failed: $e');
    }
  }());

  // Dials the EXTERNAL signaling broker (`wss://signaling.usectrl.dev` by
  // default). Never awaited: the ready banner does not wait for a remote host,
  // however quickly it usually answers. The relay retries on its own, so a
  // slow or unreachable broker costs remote pairing until it connects, not
  // the server's start.
  _bootStepInBackground(
    'connecting relay (${config.signalingUrl})',
    relayHost.start,
    meanwhile: 'devices that reach this server over the relay cannot connect',
  );

  // mDNS LAN advertisement, the persisted share-this-server tunnel and
  // relay-usage accounting. Started after the RPC port bound (paths embed it)
  // and after the relay host exists (usage reads its counters).
  final networkRuntime = NetworkRuntime(
    config: config,
    descriptorService: descriptorService,
    boundPort: server.boundPort,
    relayHost: relayHost,
  );
  networkRuntimeHolder.value = networkRuntime;
  // mDNS + tunnel: also network, also off the path to the banner.
  //
  // demo: skipped. A public demo is reached at a known URL behind a proxy; it
  // has no business advertising itself on the host's LAN or opening a tunnel.
  if (demo == null) {
    _bootStepInBackground(
      'starting network runtime (mDNS + tunnel)',
      networkRuntime.start,
      meanwhile: 'LAN discovery and the tunnel are not up',
    );
  }

  // The presence roster carries humans only: agent status is derived by each
  // client from the run log it already watches (`deriveAgentLiveState`), so a
  // second, synthesized agent lane had no reader.
  _bootMark('starting background listeners');

  // The pipeline/orchestration lifecycle listeners that the desktop used to run
  // in-process now run here, so a thin client connected to this server keeps
  // pipelines resuming, scheduled triggers firing and orchestration runs mapping
  // to terminal states. (CEO seeding, memory harvest, calendar sync, newsfeed
  // seed and embedding backfill are not yet relocated — documented follow-ups.)
  // Workspace bootstrap: when a workspace is created (`workspace.create`
  // publishes `WorkspaceCreated` for the id it minted), seed its CEO +
  // specialist agents and the built-in pipelines/triggers. The
  // desktop used to do this in-process; on a thin client the server owns the
  // DB + agent files, so it runs here. Idempotent + self-logging (never throws
  // into the bus).
  final workspaceSeeder = WorkspaceSeeder(
    agentRepository: agentRepository,
    filesystem: workspaceFilesystem,
    pipelineRepository: pipelineRepository,
    triggerRepository: pipelineTriggerRepository,
    // Remembers which built-in triggers were seeded, so one the user deleted
    // is not re-created by the next boot's reconcile.
    settingsRepository: workspaceSettingsRepository,
  );
  // Hand it to the demo's pool (see `demoBaseSeeder` above).
  demoBaseSeeder = workspaceSeeder;
  eventBus.on<WorkspaceCreated>().listen(
    (event) => bootWork.track(() async {
      await workspaceSeeder.seed(
        event.workspaceId,
        // demo: the same curated whitelist everywhere pipelines are written —
        // this listener is unawaited, so an unfiltered seed here re-added the
        // catalogue the seeder's prune had just removed.
        onlyPipelineIds: demo == null ? null : kDemoPipelineIds,
      );
      // A workspace deleted while it was being seeded had its directory
      // removed under the seeder, whose later writes recreated it. Remove
      // what they left, so a deleted workspace keeps no files.
      try {
        if (await workspaceRepository.getById(event.workspaceId) == null) {
          await workspaceDbs.dropAndClose(event.workspaceId);
        }
      } on Object catch (e) {
        // A shutdown can close the databases first; never throw into the bus.
        CcHostLog.warning(
          'workspace ${event.workspaceId}: files left after seeding not '
          'checked: $e',
        );
      }
    }()),
  );
  // Seed built-in pipelines into every workspace at boot so older
  // workspaces pick up graph changes. Writes nothing in steady state; a
  // built-in is read-only, so only whether it is on survives the seed.
  // CROSS-WORKSPACE BY DESIGN: startup reconciler delivering a pipeline seed.
  //
  // `resumeAll` AWAITS this (`pipelineReconcile`): a seed that adds a terminal
  // node unblocks stuck runs only if reconcile lands first.
  final pipelineReconcile = () async {
    try {
      final all = await workspaceRepository.watchAll().first;
      for (final ws in all) {
        if (bootWork.stopping) {
          return;
        }
        // demo: the same curated whitelist the seeder prunes to — an
        // unfiltered reconcile would re-add the rest of the catalogue on
        // every boot.
        await workspaceSeeder.reseedPipelines(
          ws.id,
          onlyPipelineIds: demo == null ? null : kDemoPipelineIds,
        );
      }
    } on Object catch (e) {
      CcHostLog.warning('built-in pipeline reconcile failed: $e');
    }
  }();
  bootWork.track(pipelineReconcile);
  // Skills antivirus on-disk trigger: watch every workspace's skills dir and
  // publish SkillUpdated(origin: watch) for out-of-band edits, which the
  // seeded skill_analysis trigger turns into an analysis run. Arming is O(1)
  // (native watch, no tree scan); the service only reacts to events.
  final skillWatch = SkillWatchService(
    workspaces: workspaceRepository,
    filesystem: workspaceFilesystem,
    eventBus: eventBus,
    bundles: skillBundles,
  );
  // demo: no repos are ever registered, so there is nothing to watch, and the
  // skills surface is denied at the op layer.
  if (demo == null) {
    skillWatch.start();
  }

  // Seed the built-in starter eval suites (PRD 21 §5) so the evals feature
  // proves itself on CC's own workflows from day one. Idempotent by name
  // (skips a suite that already exists), self-logging (never throws into the
  // bus). Workspace-scoped writes only.
  eventBus.on<WorkspaceCreated>().listen(
    (event) => unawaited(() async {
      try {
        final suites = buildStarterSuites(
          event.workspaceId,
          now: DateTime.now(),
          newId: () => const Uuid().v4(),
        );
        for (final suite in suites) {
          final existing = await evalsRepository.suiteByName(
            event.workspaceId,
            suite.name,
          );
          if (existing == null) {
            await evalsRepository.upsertSuite(suite);
          }
        }
      } on Object catch (e, st) {
        CcHostLog.error(
          'cc_server: starter eval-suite seeding failed: $e',
          e,
          st,
        );
      }
    }()),
  );

  // Team leader-routing: a ticket assigned to a team dispatches the leader in
  // its routed space; a member run the leader woke wakes it again (no_action).
  final teamRoutingService = TeamRoutingService(
    eventBus: eventBus,
    teamRepository: teamRepository,
    agentRepository: agentRepository,
    ticketRepository: ticketRepository,
    runLogRepository: agentRunLogRepository,
    wakeRepository: wakeRepository,
    activityRepository: TeamActivityRepositoryImpl(workspaceDbs),
    leaderDispatch: peers.teamLeader,
  )..start();
  final pipelineTriggerDispatcher = PipelineTriggerDispatcher(
    eventBus: eventBus,
    engine: pipeline.engine,
    triggerRepository: pipelineTriggerRepository,
  );
  // demo: never subscribe. Seeded `ticket_to_pr` has an enabled
  // TicketAssigned trigger; `tickets.assign` is allowed, and without this
  // gate assigning a ticket would `engine.start` a bash-bearing pipeline.
  if (demo == null) {
    pipelineTriggerDispatcher.start();
  }
  // Time-based triggers: ticks every minute, fires due cron/interval schedules
  // (CatchUpLatestOnly) and records each fire in the cron_executions ledger so
  // a restart mid-slot never double-starts a run. Evaluated in UTC.
  final pipelineScheduler = PipelineSchedulerService(
    triggerRepository: pipelineTriggerRepository,
    engine: pipeline.engine,
    ledger: CronExecutionLedgerImpl(workspaceDbs),
    // A trigger's `timezone` is an IANA zone; evaluate its cron there.
    scheduler: TimezoneZoneConverter.instance.scheduler(),
  );
  // After the reconcile, so a schedule that is due fires against the seeded
  // pipelines. Chained rather than awaited: the reconcile opens every
  // workspace's database, and the ready banner does not wait for that.
  if (demo == null) {
    unawaited(
      pipelineReconcile.whenComplete(() {
        if (!bootWork.stopping) {
          pipelineScheduler.start();
        }
      }),
    );
  }
  final subPipelineResumeListener = SubPipelineResumeListener(
    eventBus: eventBus,
    engine: pipeline.engine,
    repository: pipelineRunRepository,
  );
  if (demo == null) {
    subPipelineResumeListener.start();
  }
  // Bound the growth of append-only audit/log tables (activity_log,
  // webhook_deliveries, cron_executions) plus finished runs' activity
  // transcripts: daily prune past a generous per-table window.
  final databaseRetention = DatabaseRetentionService(
    workspaces: workspaceDbs,
    global: globalDb,
    dataDir: config.dataDir,
    onError: (message) => CcHostLog.warning('retention: $message'),
  )..start();
  // Harness transcripts age out on the same cadence. They are keyed by
  // conversation AND agent while the deletion signal (SpaceDeleted) carries
  // neither, so precise deletion would mean the store querying the database —
  // the dependency it exists without. A transcript is a cache: a stale one
  // costs disk, never correctness, because a deleted conversation's id is
  // never resumed.
  final transcriptRetention = Timer.periodic(const Duration(hours: 24), (_) {
    bootWork.track(() async {
      try {
        final removed = await transcriptStore.pruneAll(
          dataDir: config.dataDir,
        );
        if (removed > 0) {
          CcHostLog.info('retention: pruned $removed harness transcript(s)');
        }
      } on Object catch (e) {
        CcHostLog.warning('retention: harness transcript prune failed: $e');
      }
    }());
  });
  // ONE boot-time skill re-verification pass (PRD 23 §6): after a server
  // upgrade that bumps the scanner rules version, installed skills' verdicts
  // predate the tightened rules and get one re-examination (clears or
  // quarantines + detaches). Steady state: a no-op. Everything continuous is
  // event-driven — gated writes and the skills-dir watcher publish
  // SkillUpdated, which the skill_analysis trigger re-scans within seconds.
  SkillReVerifyService(
    workspaces: workspaceRepository,
    bundles: skillBundles,
    quarantineGuard: skillQuarantineGuard,
    onError: (message) => CcHostLog.warning('skill re-verify: $message'),
  ).start();
  final pipelineCostRollupListener = PipelineCostRollupListener(
    eventBus: eventBus,
    runLogRepository: agentRunLogRepository,
    runRepository: pipelineRunRepository,
  )..start();
  // Budget governance (PRD 09): evaluate an agent's spend the moment and run
  // completes — a soft-threshold crossing records a warning incident, and an
  // exhausted budget records a hard incident AND auto-pauses the agent (its
  // lifecycle flips to `paused`, so it stops being dispatchable).
  final budgetEvaluationListener = BudgetEvaluationListener(
    eventBus: eventBus,
    governance: BudgetGovernanceService(
      agentRepository: agentRepository,
      enforcement: BudgetEnforcementService(
        agentRunLogRepository: agentRunLogRepository,
        agentRepository: agentRepository,
        eventBus: eventBus,
      ),
      budgetRepository: DaoBudgetPolicyRepository(workspaceDbs),
      eventBus: eventBus,
      activityLogger: ActivityLogger(eventBus: eventBus),
    ),
  )..start();
  final pipelineStepResumeListener = PipelineStepResumeListener(
    eventBus: eventBus,
    runLogRepository: agentRunLogRepository,
    engine: pipeline.engine,
    // Plan drift (PRD 17 §6): a finished node that diverged from its
    // declared scope under `stopAndAsk` HOLDS here until the operator
    // resumes it via `orchestration.continueNode`.
    driftGate: planDriftService.evaluate,
  );
  if (demo == null) {
    pipelineStepResumeListener.start();
  }
  final agentRunTaskCompleter = AgentRunTaskCompleter(
    eventBus: eventBus,
    runLogRepository: agentRunLogRepository,
    runOutputs: agentRunLogRepository,
    messagingRepository: messagingRepository,
    // Harvest only needs that agent's newest message text.
    latestAgentContent: messagingRepository.latestAgentContent,
  )..start();
  final orchestrationRunListener = OrchestrationRunListener(
    eventBus: eventBus,
    orchestrations: orchestrationRepository,
    ticketWorkflow: ticketWorkflow,
  )..start();
  // Meeting-summary finalizer: drives a meeting `processing → done` on its
  // summary run's terminal event (and sweeps meetings stranded `recording` /
  // `processing` by a previous session). The desktop ran this in-process; on a
  // thin-client topology the server owns the meeting + pipeline-run DAOs, so it
  // runs here.
  final meetingReconciler = MeetingSummaryReconciler(
    eventBus: eventBus,
    runRepository: pipelineRunRepository,
    meetingRepository: meetingRepository,
  )..start();
  // Resumes the pipelines in flight when the server stopped (best-effort).
  Future<void> resumePipelines() async {
    // BEFORE resumeAll, always: a background-index run row is a projection of
    // work the code-graph watcher owns, not a resumable pipeline. Left in
    // place, `resumeAll` would find its running `index` step and execute the
    // pipeline's own body — a full index of the LINKED checkout (never the
    // worktree partition the row was for) during boot, which is precisely what
    // deferring the watcher until after the ready banner exists to prevent.
    final closed = await codeIndexRunReporter.reapInterrupted();
    if (closed > 0) {
      CcHostLog.info(
        'cc_server: closed $closed interrupted code-index run(s)',
      );
    }
    // Same rule for the skill-analysis projection runs: they are the scan
    // ops' rows, not resumable pipelines — close them before resumeAll.
    final closedSkillRuns = await skillAnalysisReporter.reapInterrupted();
    if (closedSkillRuns > 0) {
      CcHostLog.info(
        'cc_server: closed $closedSkillRuns interrupted skill-analysis '
        'run(s)',
      );
    }
    // Resume against the RECONCILED graph, not whatever this workspace was
    // last seeded with — a run stuck on a stale pipeline only completes if
    // the seed that fixes it is already written. Bounded: the reconcile is
    // an ordering preference, not a prerequisite, and resume must never be
    // the thing a slow/stuck seed pass takes down with it.
    await pipelineReconcile.timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        CcHostLog.warning(
          'cc_server: built-in pipeline reconcile still running after 30s; '
          'resuming pipelines against the pipelines as they stand',
        );
      },
    );
    if (demo == null) {
      await pipeline.engine.resumeAll();
      // The boot-time backstop again every 15 minutes, for a server that
      // stays up longer than a stalled step's timeout.
      pipeline.engine.startLivenessSweep();
    }
  }

  // Crash recovery for agent RUNS and the tickets behind them, once at boot
  // after the ready banner: the reaper FINISHES first (it never ends a row
  // this process started), then the pipeline resume, the goal reconcile
  // (`/goal` survives restarts) and the stranded-ticket sweep.
  final budgetEnforcement = BudgetEnforcementService(
    agentRunLogRepository: agentRunLogRepository,
    agentRepository: agentRepository,
    eventBus: eventBus,
  );
  final wakeQueue = runQueues.buildWakeQueue(
    wakes: wakeRepository,
    conversations: conversationRepository,
    eventBus: eventBus,
    agents: agentRepository,
    runLogs: agentRunLogRepository,
    messagingRepository: messagingRepository,
    messagingService: messagingService,
    agentDispatch: agentDispatch,
    workspaces: globalDb.workspaceRegistryDao,
    isMember: (workspaceId, userId) async =>
        await membershipRepository.getMember(workspaceId, userId) != null,
    takenOver: (workspaceId, spaceId) async =>
        await takeoverHolder.value?.isActive(workspaceId, spaceId) ?? false,
    budgetBlocked: (workspaceId, agentId) async =>
        await budgetEnforcement.checkInvocationBlock(
          agentId: agentId,
          workspaceId: workspaceId,
        ) !=
        null,
  );
  serverGoals.attachWakeQueue(runQueues, wakeQueue);
  learning.attachWakeQueue(runQueues, wakeQueue, wakes: wakeRepository);
  wakeRules.attach(wakes: wakeRepository, queue: wakeQueue);
  peers.attach(wakeQueue);
  ServerUnattended.wire(
    eventBus: eventBus,
    workspaceDbs: workspaceDbs,
    settings: workspaceSettingsRepository,
    questions: agentQuestions,
    confirmations: pendingConfirmationRegistry,
    runLogs: agentRunLogRepository,
    agents: agentRepository,
    goals: serverGoals,
    wakes: wakeRepository,
    runQueues: runQueues,
    dispatch: agentDispatchService,
    adapter: agentDispatch,
    messagingService: messagingService,
    messages: messagingRepository,
    compaction: conversationCompactionService,
    members: membershipRepository,
    workspaceIds: globalDb.workspaceRegistryDao.liveIds,
    spaces: spaceData,
  );
  unawaited(
    recoverRunsAtBoot(
      reapOrphans: (
        name: 'orphan-run reap',
        run: () => OrphanRunReaper(
          runLogRepo: agentRunLogRepository,
          ticketRepo: ticketRepository,
          ticketWorkflow: ticketWorkflow,
          processControl: const ProcessControlService(),
          eventBus: eventBus,
          budgetEnforcement: budgetEnforcement,
          startedBefore: bootStartedAt,
        ).reap(),
      ),
      afterReap: [
        // The rules' guard is registered before the queue delivers anything.
        (name: 'wake rules start', run: wakeRules.start),
        (name: 'wake queue start', run: runQueues.startWakeQueue),
        (name: 'peer ask sweep', run: peers.start),
        (name: 'pipeline resumeAll', run: resumePipelines),
        (name: 'goal sweep', run: () async => goalSupervisor.start()),
        (name: 'improvement sweep', run: learning.start),
        (
          name: 'stranded-ticket reconciliation',
          run: () => StrandedTicketReconciler(
            ticketRepo: ticketRepository,
            agentRepo: agentRepository,
            runLogRepo: agentRunLogRepository,
            ticketWorkflow: ticketWorkflow,
            budgetEnforcement: budgetEnforcement,
          ).reconcile(),
        ),
      ],
    ),
  );

  // Start the MCP surface when the persisted config has it enabled. A
  // companion bind failure (TLS topology, port in use) is logged but does not
  // abort the RPC server.
  //
  // demo: NOT started. Nulling `mcpControl` in the catalog only removes the
  // `mcp.*` OPS — the HTTP surface is mounted by this separate call, so
  // without this guard `/mcp` and `/sse` stayed live on a public demo (and
  // `/sse` held the connection open, which is how this was found).
  try {
    if (demo == null) {
      await mcpControl.startIfEnabled();
    }
    final mcpStatus = await mcpControl.status();
    if (mcpStatus.running) {
      CcHostLog.info(
        'cc_server MCP surface mounted on the main listener '
        '(/mcp on :${mcpStatus.port})',
      );
    }
  } catch (e) {
    CcHostLog.warning('cc_server MCP surface failed to start: $e');
  }
  // Load the persisted external-MCP approval posture and apply it to the shared
  // dispatcher's tier gate before the first tool call.
  try {
    await mcpClientControl.init();
    // The server owner's personal servers of earlier releases are gone, and
    // so is what they kept.
    await mcpClientControl.deleteLegacyPersonalFiles();
    await mcpServerSecrets.deleteLegacyPersonal();
  } catch (e) {
    CcHostLog.warning(
      'cc_server: external MCP approval posture load failed: $e',
    );
  }
  final ccServer = CcServer._(globalDb, workspaceDbs, server, mcpControl)
    .._skillEvaluation = skillEvaluationService
    .._meetingReconciler = meetingReconciler
    .._goalSupervisor = goalSupervisor
    .._meetingRecording = meetingRecording
    .._dictationService = dictationService
    .._voiceModelControl = voiceModelControl
    .._embeddingModelControl = embeddingModelControl
    .._diarizationModelControl = diarizationModelControl
    .._relayHost = relayHost
    .._pairedDeviceWatch = pairedDeviceWatch
    .._networkRuntime = networkRuntime
    .._presenceHub = presenceHub
    .._checkerListener = checkerListener
    .._runQueues = runQueues
    .._learning = learning
    .._worktreeGcListener = worktreeGcListener
    .._rigEventListener = rigEventListener
    .._notificationFeedRecorder = notificationFeedRecorder
    .._webPushService = webPushService
    .._agentAwaitingInput = agentAwaitingInput
    .._codeGraphWatch = codeGraphWatch
    .._lspSupervisor = lspSupervisor
    .._workspaceMcpServers = workspaceMcpServers
    .._codeServer = codeServerSessions
    .._rigs = rigService
    .._agentDispatch = agentDispatch
    .._codeExecutions = codeMode.service
    .._nativeSandbox = nativeSandbox
    .._sandboxManager = sandboxManager
    .._pendingConfirmations = pendingConfirmationRegistry
    .._approvalEscalation = approvalEscalation
    .._auditStream = auditStream
    .._skillWatch = skillWatch
    .._pipelineScheduler = pipelineScheduler
    .._stopPipelines = pipeline.engine.dispose
    .._databaseRetention = databaseRetention
    .._transcriptRetention = transcriptRetention
    .._debugSupervisor = debugSupervisor
    .._astParsers = astParsers
    .._serverAnalytics = telemetry.analytics
    .._eventListenerStops.add(activityLogPersister.dispose)
    .._eventListenerStops.add(agentRunTaskCompleter.dispose)
    .._eventListenerStops.add(budgetEvaluationListener.dispose)
    .._eventListenerStops.add(multiVendorTicketSyncCoordinator.dispose)
    .._eventListenerStops.add(orchestrationRunListener.dispose)
    .._eventListenerStops.add(pipelineCostRollupListener.dispose)
    .._eventListenerStops.add(pipelineStepResumeListener.dispose)
    .._eventListenerStops.add(pipelineTriggerDispatcher.dispose)
    .._eventListenerStops.add(subPipelineResumeListener.dispose)
    .._eventListenerStops.add(teamRoutingService.dispose)
    // Its reach rechecks and retries are timers; none outlives the server.
    .._eventListenerStops.add(prRepoVisibility.dispose)
    .._eventListenerStops.add(() => unawaited(profileCacheCredSub.cancel()))
    .._chatConnector = chatConnector
    .._githubClients = githubClients
    .._forgeHttpClients = forgeHttpClients;

  telemetry.analytics?.reportStarted(workspaceRepository);
  // Facts, messages and symbols written while the embedding model was missing
  // have no vector: fill them whenever the model is installed, now included.
  // "Now" is half a minute after the banner. The pass opens every workspace's
  // database and code index and scans each for rows without a vector, which
  // is the heaviest read a boot does, and it finds nothing on most of them.
  // demo: no model is installed and seeded memory is keyword-only by design.
  if (demo == null) {
    afterReady.add(const Duration(seconds: 30), 'embedding backfill', () {
      ccServer._embeddingBackfill = BackfillEmbeddingsUseCase(
        workspaces: workspaceDbs,
        facts: memoryFactRepository,
        messages: messagingRepository,
        codeGraph: DaoCodeGraphRepository(
          workspaceDbs,
          embeddingService: embeddingService,
        ),
        embedder: embeddingService,
        onError: (workspaceId, error, _) => CcHostLog.warning(
          'cc_server: embedding backfill failed for workspace $workspaceId: '
          '$error',
        ),
      ).runWhenInstalled(embeddingModelControl.watch());
    });
  }
  // Connect every workspace's configured MCP servers; never blocks boot.
  // demo: none (it has no ops to configure them).
  if (demo == null) {
    unawaited(
      _connectMcpServers(
        workspaces: workspaceMcpServers,
        workspaceRepository: workspaceRepository,
      ),
    );
  }

  // The open-PR poller sweeps every workspace's linked repos: cheap conditional
  // (ETag) probes on a fast cadence for watched workspaces, a slow baseline for
  // the rest, full GraphQL fetch + snapshot diff only when something actually
  // changed. Changes land in the caches table (pushing the live PR list to
  // every subscribed andnt), publish domain events (new PR / merged / closed
  // → notifications), and signal open PR-detail streams to re-validate.
  // demo: never sweep. The demo's poller is a no-op subclass anyway, but the
  // real one must not be armed on a host with no forge credential.
  if (demo == null) {
    openPrPoller.start();
  }
  ccServer._openPrPoller = openPrPoller;
  if (demo == null) {
    ccServer._eventListenerStops
      ..addAll(_scheduleLinearRenewal(linearClients, workspaceRepository))
      ..addAll(
        _scheduleRepoLinkSweep(
          githubClients,
          workspaceRepository,
          repoAccess,
          forgeAutomationTokens,
        ),
      );
  }
  if (embeddedConnect != null) {
    ccServer._eventListenerStops.add(() => unawaited(embeddedConnect.close()));
  }
  if (slackGrants != null) {
    ccServer._eventListenerStops.add(slackGrants.relay.close);
  }
  ccServer._demo = demo;
  ccServer._demoMeeting = demoMeeting;
  ccServer._prChangeSignals = prChangeSignals;
  final githubActivityPoller = _buildViewerActivityPollers(
    githubClients: githubClients,
    forgeCredentials: forgeCredentials,
    workspaceRepository: workspaceRepository,
    membershipRepository: membershipRepository,
    eventBus: eventBus,
    prChangeSignals: prChangeSignals,
    repoWorkspaceIndex: repoWorkspaceIndex,
    openPrPoller: openPrPoller,
    globalDb: globalDb,
  );

  // demo: polling GitHub is egress, and there is no account to poll for.
  if (demo == null) {
    githubActivityPoller.start();
  }
  ccServer._githubActivityPoller = githubActivityPoller;
  // Started earlier, where its seams live; bound here because `ccServer` is
  // declared only now.
  ccServer._prConversationPoller = prConversationPoller;

  // Vendor webhooks require this server to be publicly reachable, which it
  // often is not (no tunnel). A modest periodic pull keeps vendor-side ticket
  // changes flowing in  anddless; the sweep skips workspaces with no enabled
  // pull-capable config, and `applyPull` dedupes anything a webhook already
  // delivered.
  // demo: no vendor sync — `ticket_sync.*` is denied and there are no vendor
  // credentials, so the sweep would only make failing outbound calls.
  //
  // Tracked so shutdown waits for it before closing the databases, and one
  // at a time: a sweep slower than its period is not run twice at once.
  var ticketSweepRunning = false;
  ccServer._ticketSyncPullTimer = demo != null
      ? null
      : Timer.periodic(const Duration(minutes: 5), (_) {
          if (ticketSweepRunning) {
            return;
          }
          ticketSweepRunning = true;
          bootWork.track(() async {
            try {
              final engine = ticketSyncEngineRef;
              if (engine == null) {
                return;
              }
              final workspaces = await workspaceRepository.watchAll().first;
              for (final w in workspaces) {
                if (bootWork.stopping) {
                  return;
                }
                final configs = await ticketSyncConfigRepository
                    .enabledForWorkspace(w.id);
                if (configs.any((c) => c.direction.allowsPull)) {
                  await engine.pullNow(workspaceId: w.id);
                }
              }
            } on Object catch (e) {
              CcHostLog.warning(
                'cc_server: ticket sync pull sweep failed: $e',
              );
            } finally {
              ticketSweepRunning = false;
            }
          }());
        });

  // The server syncs every workspace's connected calendar into its DB on a fixed
  // cadence (no-op until an account is connected through the Google sign-in);
  // thin clients (web/desktop) just READ the result over the existing
  // `calendar.watch*` RPC surface.
  // demo: the seeded calendar is fictional and static; syncing would dial
  // Google for an account that does not exist.
  if (demo == null) {
    serverCalendar.start();
  }
  ccServer._calendarSync = serverCalendar.sync;
  // "Meeting starting soon" alerts over the synced events. Local reads only,
  // so it runs in a demo too.
  ccServer._meetingAlerts = MeetingAlertSweep(
    calendarRepository: calendarRepository,
    workspaceRepository: workspaceRepository,
    userPreferences: userPreferencesRepository,
    eventBus: eventBus,
  )..start();
  // Pull request reminders a person set: a notification to that person when
  // each comes due. Its first pass at start fires those that came due while
  // the server was down. Local reads only, so it runs in a demo too.
  ccServer._prReminders = PrReminderSweep(
    store: prReminderStore,
    workspaceRepository: workspaceRepository,
    members: membershipRepository,
    eventBus: eventBus,
  )..start();
  ccServer._weatherService = weatherService;
  ccServer._soundscapeHub = soundscapeHub;
  // demo: the weather service fetches a public API — still egress.
  if (demo == null) {
    weatherService.start();
  }

  // A worker that vanishes mid-run has its lease reaped and the job retried per
  // its policy or surfaced as failed — never silently lost. Short cadence so a
  // dead worker's jobs recover quickly; the reap is cheap (indexed scan).
  ccServer._fleetScheduler = fleetScheduler;
  ccServer._fleetLocalExecutor = localJobExecutor;
  ccServer._fleetReapTimer = Timer.periodic(const Duration(seconds: 30), (_) {
    bootWork.track(() async {
      try {
        await fleetScheduler.reapExpiredLeases();
      } on Object catch (e) {
        CcHostLog.warning('cc_server: fleet lease reap failed: $e');
      }
    }());
  });

  // The newsfeed is PER-USER (global tables, not workspace-scoped) and
  // fetched SERVER-SIDE only — the thin clients (web / desktop) just read
  // the synced articles, they never fetch RSS themselves. So the server owns
  // the schedule: seed the default feeds for every user on first run, fetch
  // once shortly after the banner so a freshly-connected client sees new
  // articles without asking, then refresh on a fixed cadence. Users created
  // after boot seed lazily via `newsfeed.seedDefaultFeedsIfEmpty` when they
  // first open the newsfeed. Relocated here from the old desktop bootstrap
  // (which no longer opens the DB). Best-effort: a network failure is logged,
  // never fatal.
  Future<void> refreshAllUsersNewsfeeds() async {
    // CROSS-WORKSPACE BY DESIGN: the newsfeed is per-USER and users are a
    // global registry — the sweep fans out to every user's own feeds.
    final users = await globalDb.userDao.getAll();
    for (final user in users) {
      if (bootWork.stopping) {
        return;
      }
      await newsfeedRepository.seedDefaultFeedsIfEmpty(user.id);
      await newsfeedRepository.refreshAll(user.id);
    }
  }

  // A dozen feeds fetched and parsed on this isolate: not beside the first
  // client's requests. The articles of the last run are already stored.
  afterReady.add(const Duration(seconds: 10), 'newsfeed refresh', () {
    bootWork.track(() async {
      try {
        await refreshAllUsersNewsfeeds();
      } on Object catch (e, st) {
        CcHostLog.error('cc_server: newsfeed seed/refresh failed: $e', e, st);
      }
    }());
  });
  ccServer
    .._bootWork = bootWork
    .._afterReady = afterReady
    .._newsfeedRefreshTimer = Timer.periodic(const Duration(minutes: 30), (_) {
      bootWork.track(() async {
        try {
          await refreshAllUsersNewsfeeds();
        } on Object catch (e) {
          CcHostLog.warning('cc_server: newsfeed refresh failed: $e');
        }
      }());
    });

  // Runtime-state GC (PRD 09): reap agent runtime-state rows stale past the
  // 7-day threshold. Mirrors the orphan-run reaper — one best-effort sweep at
  // boot (clearing rows a prior session left behind) plus a periodic sweep.
  final runtimeStateGcSweeper = RuntimeStateGcSweeper(
    repository: DaoAgentRuntimeStateRepository(workspaceDbs),
  );
  bootWork.track(() async {
    try {
      await runtimeStateGcSweeper.sweep();
    } on Object catch (e) {
      CcHostLog.warning('cc_server: initial runtime-state GC sweep failed: $e');
    }
  }());
  ccServer._runtimeStateGcSweepTimer = Timer.periodic(
    const Duration(hours: 6),
    (_) {
      bootWork.track(() async {
        try {
          await runtimeStateGcSweeper.sweep();
        } on Object catch (e) {
          CcHostLog.warning('cc_server: runtime-state GC sweep failed: $e');
        }
      }());
    },
  );

  // How far this server can be reached and who operates it, always printed so
  // an operator sees it next to the ready banner.
  _emitLog(
    false,
    describeServerExposure(
      config,
      ownerUserId: ownerUserId,
      hostExecution: hostExecutionPosture,
    ),
  );
  // The ready banner the desktop parses (cc_server_process.dart). Emitted
  // directly like the booting line — always printed, no `[level]` prefix.
  _emitLog(
    false,
    readyLine(
      host: config.bindHost,
      port: server.boundPort,
      dataDir: config.dataDir,
      workspaces: initialWorkspaces.length,
    ),
  );
  _announceBootSummary();
  // What the process holds once the work boot started has settled, and again
  // once idle workspaces have had time to close: the numbers a "the server
  // uses a lot of memory" report starts from. The peak covers the boot itself.
  void reportMemory(String when) {
    _announce(
      'cc_server: $when after ready: ${_residentMemoryMb()} MB resident '
      '(peak ${ProcessInfo.maxRss ~/ (1024 * 1024)} MB), '
      '${workspaceDbs.openCount} workspace database(s) open',
    );
    // Each open workspace keeps its isolates and page caches. One that is
    // open because something watches or polls it stays open until that stops.
    for (final MapEntry(key: id, value: why)
        in workspaceDbs.describeOpen().entries.take(8)) {
      _announce('cc_server:   workspace $id is open ($why)');
    }
  }

  afterReady
    ..add(const Duration(seconds: 90), 'memory report', () {
      reportMemory('90s');
    })
    ..add(const Duration(minutes: 10), 'memory report', () {
      reportMemory('10min');
    })
    ..start();

  // The demo's pool warm-up and reaper start here for exactly the reason
  // indexing does: seeding a workspace is seconds of SQLite writes, and the
  // desktop supervisor kills a child that has not printed the banner in 20s.
  unawaited(demo?.start() ?? Future<void>.value());

  // Background code-graph indexing starts only AFTER the ready banner. The
  // desktop parses that banner with a hard 20s timeout and kills the child on
  // expiry (cc_server_process.dart), so indexing must never compete with the
  // path to it. The service additionally holds its first sweep for
  // `--code-index-defer` seconds so the desktop's initial RPC burst lands on
  // an idle database connection.
  // Enclosures arm after the banner for the same reason indexing does: the
  // desktop kills this process if the banner is late, and a hypervisor probe
  // plus an orphan sweep is exactly the kind of work that must not be on the
  // path to it.
  unawaited(() async {
    try {
      await rigCredentials.start();
      qemuBackend.credentialPort = rigCredentials.port;
      smolvmBackend.credentialPort = rigCredentials.port;
      // Egress proxies are per-rig now — each launch starts listeners bound
      // to that rig's own allowlist — so nothing here touches the shared
      // sandbox proxies, whose single mutable config every terminal spawn
      // overwrites.
      await rigService.start();
    } on Object catch (e, st) {
      // A host with no hypervisor is the common case, not an error: rigs are
      // simply unavailable and every surface says so. That stays INFO —
      // a full trace at warning on every boot of every hypervisor-less host
      // is how a log stops being read. Anything else must name the failure
      // at warning: the default `--log-level` hides info, and a stack with
      // no exception is unreadable.
      if (e is RigLaunchException) {
        CcHostLog.info('cc_server: enclosures unavailable ($e)');
      } else {
        CcHostLog.warning('cc_server: enclosure start failed: $e\n$st');
      }
    }
  }());

  // After the banner, for the same reason indexing is: it touches the
  // filesystem, and a late banner costs the desktop the whole server.
  unawaited(astParsers.warm());

  if (config.codeIndexEnabled && demo == null) {
    codeGraphWatch.start();
    CcHostLog.info(
      'cc_server: code-graph indexing armed '
      '(first sweep in ${config.codeIndexDeferSeconds}s)',
    );
  } else {
    CcHostLog.info('cc_server: code-graph indexing disabled by config');
  }

  // Chat transports dial out after the banner for the sa andason indexing does:
  // the desktop kills this process if the banner is late, and an unreachable
  // provider must cost chat connectivity, never the whole server.
  // demo: no chat transports. They dial Slack/Discord and there are no
  // credentials to dial with.
  if (demo == null) {
    unawaited(() async {
      try {
        await chatConnector.start();
      } on Object catch (e, st) {
        CcHostLog.error('cc_server: chat connector start failed: $e', e, st);
      }
    }());
  }
  return ccServer;
}

Future<void> _onGuardAuditAppendError(Object error, [StackTrace? _]) async =>
    CcHostLog.warning('guard audit append failed: $error');
