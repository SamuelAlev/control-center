import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/role_personas.dart';
import 'package:test/test.dart';

/// Pins the persona text for every [AgentRole] (and no role).
void main() {
  test('strategicPosture and voiceAndTone for every role', () {
    const expected = <AgentRole?, (String, String)>{
      AgentRole.ceo: (ceoStrategicPosture, ceoVoiceAndTone),
      AgentRole.coder: (coderStrategicPosture, coderVoiceAndTone),
      AgentRole.reviewer: (reviewerStrategicPosture, reviewerVoiceAndTone),
      AgentRole.qa: (qaStrategicPosture, qaVoiceAndTone),
      AgentRole.designer: (designerStrategicPosture, designerVoiceAndTone),
      AgentRole.security: (securityStrategicPosture, securityVoiceAndTone),
      AgentRole.devops: (devopsStrategicPosture, devopsVoiceAndTone),
      AgentRole.pm: (pmStrategicPosture, pmVoiceAndTone),
      AgentRole.general: (generalStrategicPosture, generalVoiceAndTone),
      null: (generalStrategicPosture, generalVoiceAndTone),
    };
    expect(
      expected.keys.whereType<AgentRole>().toSet(),
      AgentRole.values.toSet(),
    );
    for (final MapEntry(key: role, value: (posture, voice))
        in expected.entries) {
      expect(strategicPosture(role), posture, reason: '$role');
      expect(voiceAndTone(role), voice, reason: '$role');
    }
  });
}
