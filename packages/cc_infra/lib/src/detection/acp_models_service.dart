import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_infra/src/detection/claude_code_model_catalog.dart';

/// One CLI lane's models for runs, and whether the lane itself answered
/// them (`known`): false when they stand in for a list that could not be
/// read, so the lane is unknown rather than offering only these.
typedef RunLaneModels = ({List<AcpModel> models, bool known});

/// Resolves the model catalog an adapter advertises.
///
/// Claude Code's comes live from the installed CLI ([ClaudeCodeModelCatalog]);
/// no other adapter has a catalog of its own.
class AcpModelsService {
  /// Creates a new [AcpModelsService]. Without [claudeCode] the Claude Code
  /// catalog is empty.
  AcpModelsService({this.claudeCode});

  /// The live Claude Code catalog.
  final ClaudeCodeModelCatalog? claudeCode;

  /// Returns the list of models advertised by the given [adapterId].
  Future<List<AcpModel>> listModels(String adapterId) async =>
      (await runLane(adapterId)).models;

  /// [adapterId]'s models for runs ([RunLaneModels]). [wait] false answers
  /// "unknown" rather than waiting for a first read of the CLI; [fresh]
  /// reads it again now.
  Future<RunLaneModels> runLane(
    String adapterId, {
    bool wait = true,
    bool fresh = false,
  }) async {
    final claude = claudeCode;
    if (adapterId == 'claude-code' && claude != null) {
      return claude.lane(wait: wait, fresh: fresh);
    }
    return (models: const <AcpModel>[], known: true);
  }
}
