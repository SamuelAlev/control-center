import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:test/test.dart';

void main() {
  test('each conversation, and its checker, gets an overlay of its own', () {
    expect(conversationOverlayDirName('conv-1', role: RunRole.agent), 'conv-1');
    expect(
      conversationOverlayDirName('conv-1', role: RunRole.checker),
      'conv-1_checker',
    );
    expect(
      conversationOverlayDirName(null, role: RunRole.agent),
      kSpaceOverlayDirName,
    );
  });

  test('an id that is not a plain token never becomes a path segment', () {
    for (final id in ['../x', 'a/b', '']) {
      expect(
        conversationOverlayDirName(id, role: RunRole.checker),
        kSpaceOverlayDirName,
      );
    }
  });

  group('spaceRootForOverlay (exec-grant provenance)', () {
    test('reads the space root off a per-agent overlay', () {
      // Both overlay shapes the provisioner creates: a tree's own and the
      // space's.
      expect(
        spaceRootForOverlay('/data/spaces/s1/agents/conv-1'),
        '/data/spaces/s1',
      );
      expect(
        spaceRootForOverlay('/data/spaces/s1/agents/_space'),
        '/data/spaces/s1',
      );
    });

    test('tolerates a trailing separator', () {
      expect(
        spaceRootForOverlay('/data/spaces/s1/agents/conv-1/'),
        '/data/spaces/s1',
      );
    });

    test('anything that is not an overlay has no space root', () {
      // The caller must not turn an operator-chosen path into implicit exec
      // authority just because it contains a directory called `agents`.
      expect(spaceRootForOverlay('/data/spaces/s1/repos/shop-ui'), isNull);
      expect(spaceRootForOverlay('/data/spaces/s1'), isNull);
      expect(spaceRootForOverlay('/home/me/project'), isNull);
      expect(spaceRootForOverlay(''), isNull);
      expect(spaceRootForOverlay('/agents/dev'), isNull);
      // Segment boundary: `agentsx` is not the overlay directory.
      expect(spaceRootForOverlay('/data/spaces/s1/agentsx/dev'), isNull);
    });
  });
}
