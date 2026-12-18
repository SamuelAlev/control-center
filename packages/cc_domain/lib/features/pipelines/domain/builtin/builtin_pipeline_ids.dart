import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';

/// The ids of the pipelines the server ships.
///
/// These ids are the server's: the seeder writes those rows and rewrites them
/// on every start, and a save may only switch one on or off. Nothing else may
/// create a pipeline under one of them, or the next start would replace it.
const Set<String> kBuiltInPipelineIds = {
  'cross_review',
  'dep_audit',
  'external_pr_welcome',
  'index_code',
  'meeting_summary',
  'pr_digest',
  'pr_merged_cleanup',
  'pr_review',
  'pr_triage',
  'pre_merge_gate',
  'release_notes',
  'skill_analysis',
  'ticket_to_pr',
  'workspace_backup',
};

/// The built-ins the rest of the product is built on, which therefore cannot
/// be switched off:
///
/// * `pr_review` is the review a pull request's AI review runs.
/// * `meeting_summary` writes a meeting's notes when its recording ends.
/// * `index_code` builds the code index search and agents read.
/// * `pr_merged_cleanup` collects the worktrees and folders of deleted
///   conversations, which nothing else frees.
/// * `skill_analysis` scans a skill before agents may load it.
///
/// Their triggers stay adjustable like any built-in's.
const Set<String> kAlwaysOnPipelineIds = {
  'index_code',
  'meeting_summary',
  'pr_merged_cleanup',
  'pr_review',
  'skill_analysis',
};

/// Whether [pipeline] is a built-in that cannot be switched off.
bool pipelineIsAlwaysOn(PipelineDefinition pipeline) =>
    pipeline.isBuiltIn &&
    kAlwaysOnPipelineIds.contains(pipeline.pipelineId);
