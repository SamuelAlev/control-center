import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/rigs/domain/value_objects/rig_file_transfer.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_files_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late Directory workdir;
  late Directory outside;
  late FakeRigPort rigs;
  late RigFilesTool tool;
  String? workdirAnswer;

  setUp(() {
    workdir = Directory.systemTemp.createTempSync('rig_files_work');
    outside = Directory.systemTemp.createTempSync('rig_files_outside');
    workdirAnswer = workdir.path;
    rigs = FakeRigPort(
      rigs: [
        testRig(id: 'mine', workspaceId: 'ws1'),
        testRig(id: 'theirs', workspaceId: 'ws1', conversationId: 'c2'),
        testRig(
          id: 'pats',
          workspaceId: 'ws1',
          spec: RigSpec(
            surface: RigSurface.computer,
            conversationId: 'c1',
            openedByUserId: 'pat',
            egressAllowlist: const ['github.com'],
          ),
        ),
      ],
    );
    tool = RigFilesTool(
      rigs: rigs,
      workdirOf:
          ({
            required workspaceId,
            required spaceId,
            required conversationId,
            required runRole,
          }) => workdirAnswer,
    );
  });

  tearDown(() {
    workdir.deleteSync(recursive: true);
    outside.deleteSync(recursive: true);
  });

  test('pushes a file of the working directory into the machine', () async {
    File('${workdir.path}/build/app.tar')
      ..createSync(recursive: true)
      ..writeAsStringSync('payload');
    final result = await callAsRun(tool, const {
      'rig_id': 'mine',
      'direction': 'push',
      'path': 'build/app.tar',
    });
    expect(result.isError, isFalse, reason: textOf(result));
    final drop = rigs.drops.single.files.single;
    expect(drop.name, 'app.tar');
    expect(utf8.decode(drop.bytes), 'payload');
    final out = jsonDecode(textOf(result)) as Map;
    expect(out['guest_paths'], ['/home/cc/Drop/app.tar']);
  });

  test(
    'refuses a path outside the working directory, links included',
    () async {
      File('${outside.path}/secret').writeAsStringSync('no');
      Link('${workdir.path}/link').createSync('${outside.path}/secret');
      for (final path in [
        '${outside.path}/secret',
        '../${outside.uri.pathSegments.where((s) => s.isNotEmpty).last}/secret',
        'link',
      ]) {
        final result = await callAsRun(tool, {
          'rig_id': 'mine',
          'direction': 'push',
          'path': path,
        });
        expect(result.isError, isTrue, reason: path);
      }
      expect(rigs.drops, isEmpty);
    },
  );

  test('pulls a file into rig-files without overwriting', () async {
    rigs.guestFiles['/home/cc/out/report.txt'] = RigFileBytes(
      name: 'report.txt',
      bytes: bytesOf('first'),
    );
    File('${workdir.path}/rig-files/report.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync('the run wrote this');
    final result = await callAsRun(tool, const {
      'rig_id': 'mine',
      'direction': 'pull',
      'path': '/home/cc/out/report.txt',
    });
    expect(result.isError, isFalse, reason: textOf(result));
    final out = jsonDecode(textOf(result)) as Map;
    expect(out['path'], 'rig-files${Platform.pathSeparator}report-1.txt');
    expect(
      File('${workdir.path}/rig-files/report.txt').readAsStringSync(),
      'the run wrote this',
    );
    expect(File('${workdir.path}/${out['path']}').readAsStringSync(), 'first');
  });

  test('a pulled image also comes back to look at', () async {
    rigs.guestFiles['/tmp/shot.png'] = RigFileBytes(
      name: 'shot.png',
      bytes: bytesOf('png'),
      mediaType: 'image/png',
    );
    final result = await callAsRun(tool, const {
      'rig_id': 'mine',
      'direction': 'pull',
      'path': '/tmp/shot.png',
    });
    expect(result.content.where((c) => c.type == 'image'), hasLength(1));
  });

  test('a missing guest file says so', () async {
    final result = await callAsRun(tool, const {
      'rig_id': 'mine',
      'direction': 'pull',
      'path': '/nope',
    });
    expect(result.isError, isTrue);
  });

  test('a rig of another space answers like a missing one', () async {
    final result = await callAsRun(tool, const {
      'rig_id': 'theirs',
      'direction': 'pull',
      'path': '/etc/hostname',
    });
    expect(textOf(result), unknownRigRefusal('theirs'));
  });

  test("files of someone else's machine are the holder's", () async {
    rigs.guestFiles['/x'] = RigFileBytes(name: 'x', bytes: bytesOf('x'));
    final result = await callAsRun(tool, const {
      'rig_id': 'pats',
      'direction': 'pull',
      'path': '/x',
    });
    expect(textOf(result), rigHolderOnlyRefusal);
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats',
      'direction': 'pull',
      'path': '/x',
    }, person: 'pat');
    expect(forPat.isError, isFalse, reason: textOf(forPat));
  });

  test('no known working directory moves nothing', () async {
    workdirAnswer = null;
    final result = await callAsRun(tool, const {
      'rig_id': 'mine',
      'direction': 'pull',
      'path': '/x',
    });
    expect(result.isError, isTrue);
    expect(textOf(result), contains('working directory'));
  });

  test('declares enclosure control only', () {
    expect(tool.actionClasses, {ActionClass.enclosureControl});
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
  });
}
