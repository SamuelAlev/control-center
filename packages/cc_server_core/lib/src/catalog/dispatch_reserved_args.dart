import 'package:cc_domain/cc_domain.dart' show ValidationException;

/// The refusal kind of a person's `dispatch.dispatchAgent` that names
/// something only the server sets.
const String dispatchArgReservedKind = 'dispatch_arg_reserved';

/// Refuses a person's `dispatch.dispatchAgent` ([args]) that names
/// `instructions`, `skills`, `pipeline_run_id` or `pipeline_step_id`: a run's
/// instructions and skills are its conversation's (or a pipeline step's,
/// which the server's own pipeline path sets), never a client's.
void refuseReservedDispatchArgs(Map<String, dynamic> args) {
  const reserved = [
    'instructions',
    'skills',
    'pipeline_run_id',
    'pipeline_step_id',
  ];
  for (final name in reserved) {
    if (args[name] != null) {
      throw ValidationException(
        '$name is set by the server, never by a client.',
        code: dispatchArgReservedKind,
      );
    }
  }
}
