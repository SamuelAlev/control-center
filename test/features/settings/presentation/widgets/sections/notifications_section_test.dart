import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/notifications/notification_category.dart';
import 'package:cc_domain/core/domain/notifications/notification_sound.dart';
import 'package:cc_domain/core/domain/ports/notification_preferences_port.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/notifications/notification_sound_service.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/notifications_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/settings_shared.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' hide TimeOfDay;
// `flutter_riverpod` does not re-export `Override`; `misc.dart` is its public
// home in riverpod 3.
import 'package:riverpod/misc.dart' show Override;

import '../../../../../helpers/test_wrap.dart';

/// In-memory fake for [NotificationPreferencesPort] with configurable defaults.
class _FakeNotificationPreferences implements NotificationPreferencesPort {
  _FakeNotificationPreferences({
    this.globalEnabled = true,
    this.categoryEnabled = true,
  }) : batchPolicy = BatchDeliveryPolicy.digest2h,
       sound = NotificationSound.ping,
       volume = 1.0,
       quietHours = const QuietHoursConfig(
         enabled: false,
         start: TimeOfDay(hour: 22, minute: 0),
         end: TimeOfDay(hour: 8, minute: 0),
       );

  bool globalEnabled;
  bool categoryEnabled;
  BatchDeliveryPolicy batchPolicy;
  NotificationSound sound;
  double volume;
  QuietHoursConfig quietHours;

  @override
  Future<bool> isGlobalEnabled() async => globalEnabled;

  @override
  Future<void> setGlobalEnabled({required bool enabled}) async {
    globalEnabled = enabled;
  }

  @override
  Future<bool> isCategoryEnabled(NotificationCategory category) async =>
      categoryEnabled;

  @override
  Future<void> setCategoryEnabled(
    NotificationCategory category, {
    required bool enabled,
  }) async {
    categoryEnabled = enabled;
  }

  @override
  Future<BatchDeliveryPolicy> getBatchDeliveryPolicy() async => batchPolicy;

  final Set<String> mutedRepos = {};

  @override
  Future<Set<String>> getMutedRepos() async => mutedRepos;

  @override
  Future<void> setRepoMuted(String repoFullName, {required bool muted}) async {
    if (muted) {
      mutedRepos.add(repoFullName.toLowerCase());
    } else {
      mutedRepos.remove(repoFullName.toLowerCase());
    }
  }

  @override
  Future<void> setBatchDeliveryPolicy(BatchDeliveryPolicy policy) async {
    batchPolicy = policy;
  }

  @override
  Future<NotificationSound> getNotificationSound() async => sound;

  @override
  Future<void> setNotificationSound(NotificationSound sound) async {
    this.sound = sound;
  }

  @override
  Future<double> getVolume() async => volume;

  @override
  Future<void> setVolume(double volume) async {
    this.volume = volume;
  }

  int calendarAlertLeadMinutes = 5;

  @override
  Future<int> getCalendarAlertLeadMinutes() async => calendarAlertLeadMinutes;

  @override
  Future<void> setCalendarAlertLeadMinutes(int minutes) async {
    calendarAlertLeadMinutes = minutes;
  }

  @override
  Future<QuietHoursConfig> getQuietHours() async => quietHours;

  @override
  Future<void> setQuietHours(QuietHoursConfig config) async {
    quietHours = config;
  }
}

/// Pins the active workspace id.
class _FixedWorkspaceId extends ActiveWorkspaceIdNotifier {
  _FixedWorkspaceId(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

/// Minimal fake for [NotificationSoundService] that tracks play calls.
class _FakeNotificationSoundService extends NotificationSoundService {
  NotificationSound? lastPlayedSound;
  double? lastPlayedVolume;
  int playCallCount = 0;

  @override
  Future<void> play(NotificationSound sound, {double volume = 1.0}) async {
    lastPlayedSound = sound;
    lastPlayedVolume = volume;
    playCallCount++;
  }

  int stopCallCount = 0;

  @override
  Future<void> stop() async {
    stopCallCount++;
  }

  @override
  Future<void> dispose() async {}
}

Widget _buildSection({
  _FakeNotificationPreferences? prefs,
  _FakeNotificationSoundService? soundService,
  List<Override> overrides = const [],
}) {
  final effectivePrefs = prefs ?? _FakeNotificationPreferences();
  final effectiveSound = soundService ?? _FakeNotificationSoundService();

  // Outside testWrap on purpose: the section's unscoped FutureProviders resolve
  // in the root scope, so an override nested below testWrap never reaches them.
  return ProviderScope(
    overrides: [
      notificationPreferencesProvider.overrideWith((ref) => effectivePrefs),
      notificationSoundServiceProvider.overrideWith((ref) => effectiveSound),
      ...overrides,
    ],
    child: testWrap(
      const Scaffold(
        body: SingleChildScrollView(child: NotificationsSection()),
      ),
    ),
  );
}

void main() {
  group('NotificationsSection rendering', () {
    testWidgets('renders section header', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Notifications'), findsOneWidget);
    });

    testWidgets('orders sound and schedule above the event list', (
      tester,
    ) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      double top(String text) => tester.getTopLeft(find.text(text)).dy;

      final order = [
        'Enable notifications',
        'Sound',
        'Notification sound',
        'Volume',
        'Schedule',
        'Delivery schedule',
        'Quiet hours',
        'Alert lead time',
        'Events',
        'Agent finished',
      ].map(top).toList();
      expect(order, [...order]..sort());
    });

    testWidgets('keeps every card in view, inert, when disabled', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences(globalEnabled: false);

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pumpAndSettle();

      expect(find.text('Enable notifications'), findsOneWidget);
      for (final (card, reason) in [
        ('Sound', 'Turn on notifications to choose a sound.'),
        ('Schedule', 'Turn on notifications to set when they arrive.'),
        ('Events', 'Turn on notifications to choose which events notify you.'),
      ]) {
        expect(find.text(card), findsOneWidget);
        expect(find.text(reason), findsOneWidget);
      }
      // Three inert card bodies, the master switch outside them.
      expect(find.byType(SettingsUnavailable), findsNWidgets(3));
      expect(
        find.ancestor(
          of: find.byType(CcSwitch).first,
          matching: find.byType(SettingsUnavailable),
        ),
        findsNothing,
      );
    });

    testWidgets('a card under the switched-off master takes no input', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences(globalEnabled: false);

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pumpAndSettle();

      final quietHoursSwitch = find.descendant(
        of: find.ancestor(
          of: find.text('Quiet hours'),
          matching: find.byType(SettingsRow),
        ),
        matching: find.byType(CcSwitch),
      );
      await tester.ensureVisible(quietHoursSwitch);
      await tester.pump();
      await tester.tap(quietHoursSwitch, warnIfMissed: false);
      await tester.pump();

      expect(prefs.quietHours.enabled, isFalse);
    });

    testWidgets('carries no reason while notifications are on', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pumpAndSettle();

      expect(find.byType(SettingsReason), findsNothing);
    });

    testWidgets('renders global enable toggle', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Enable notifications'), findsOneWidget);
      expect(
        find.text('Show system notifications for events.'),
        findsOneWidget,
      );
      expect(find.byType(CcSwitch), findsWidgets);
    });

    testWidgets('renders category rows when enabled', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.byIcon(AppIcons.bot), findsOneWidget);
      expect(find.byIcon(AppIcons.ticket), findsOneWidget);
    });

    testWidgets('renders batch policy row', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Delivery schedule'), findsOneWidget);
    });

    testWidgets('renders sound row', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Notification sound'), findsOneWidget);
      expect(
        find.text('Sound played when a notification is shown.'),
        findsOneWidget,
      );
    });

    testWidgets('renders quiet hours row', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Quiet hours'), findsOneWidget);
    });

    testWidgets('renders test sound button', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Test'), findsOneWidget);
    });

    testWidgets('volume slider is present', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.byType(CcSlider), findsOneWidget);
    });

    testWidgets('renders one switch per notification category', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      // Derived from the enum rather than hardcoded: adding a category should
      // not require editing a magic number here (this assertion drifted once
      // already). The two extras are the global enable and quiet-hours toggles.
      const extras = 2;
      expect(
        find.byType(CcSwitch),
        findsNWidgets(NotificationCategory.values.length + extras),
      );
    });

    testWidgets('category titles render', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      // Every category must render a title — no silent blank row when one is
      // added. ('External PRs' used to be asserted here but no such category
      // exists; `triggerEventExternalPr` is a pipeline-trigger label.)
      expect(find.text('Agent finished'), findsOneWidget);
      expect(find.text('PR published'), findsOneWidget);
      expect(find.text('PR merged'), findsOneWidget);
      expect(find.text('New messages'), findsOneWidget);
      expect(find.text('Mentioned in pull request'), findsOneWidget);
      expect(find.text('Review requested'), findsOneWidget);
      expect(find.text('Meeting starting soon'), findsOneWidget);
      expect(find.text('Calendar disconnected'), findsOneWidget);
      // Title and subtitle share a key for these two, hence findsWidgets.
      expect(find.text('Ticket assigned'), findsWidgets);
      expect(find.text('Ticket status changed'), findsWidgets);
    });
  });

  group('Toggle interactions', () {
    testWidgets('toggling global off calls setGlobalEnabled', (tester) async {
      final prefs = _FakeNotificationPreferences(globalEnabled: true);

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pump();

      await tester.tap(find.byType(CcSwitch).first);
      await tester.pump();

      expect(prefs.globalEnabled, isFalse);
    });

    testWidgets('toggling a category off calls setCategoryEnabled', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences(categoryEnabled: true);

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pump();

      // Index 0 is the master switch and 1 is quiet hours; events come after.
      final categorySwitch = find.byType(CcSwitch).at(2);
      await tester.ensureVisible(categorySwitch);
      await tester.pump();
      await tester.tap(categorySwitch);
      await tester.pump();

      expect(prefs.categoryEnabled, isFalse);
    });

    testWidgets('toggling quiet hours on calls setQuietHours', (tester) async {
      final prefs = _FakeNotificationPreferences();

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pump();

      final quietHoursSwitch = find.descendant(
        of: find.ancestor(
          of: find.text('Quiet hours'),
          matching: find.byType(SettingsRow),
        ),
        matching: find.byType(CcSwitch),
      );
      await tester.ensureVisible(quietHoursSwitch);
      await tester.pump();
      await tester.tap(quietHoursSwitch);
      await tester.pump();

      expect(prefs.quietHours.enabled, isTrue);
    });
  });

  group('Sound picker', () {
    testWidgets('a pick plays at the set volume and keeps the list open', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences()..volume = 0.4;
      final soundService = _FakeNotificationSoundService();

      await tester.pumpWidget(
        _buildSection(prefs: prefs, soundService: soundService),
      );
      await tester.pump();

      await tester.ensureVisible(find.text('Ping'));
      await tester.pump();
      await tester.tap(find.text('Ping'));
      await tester.pumpAndSettle();
      expect(soundService.playCallCount, 0);

      await tester.tap(find.text('Chime'));
      await tester.pumpAndSettle();

      expect(prefs.sound, NotificationSound.chime);
      expect(soundService.playCallCount, 1);
      expect(soundService.lastPlayedSound, NotificationSound.chime);
      expect(soundService.lastPlayedVolume, 0.4);
      // Still open.
      expect(find.text('Soft ping'), findsOneWidget);

      await tester.tap(find.text('None'));
      await tester.pumpAndSettle();
      expect(prefs.sound, NotificationSound.none);
      expect(soundService.playCallCount, 1);
      expect(soundService.stopCallCount, 1);
    });
  });

  group('Sound test button', () {
    testWidgets('tapping test button calls play', (tester) async {
      final soundService = _FakeNotificationSoundService();

      await tester.pumpWidget(_buildSection(soundService: soundService));
      await tester.pump();

      await tester.ensureVisible(find.text('Test'));
      await tester.pump();
      await tester.tap(find.text('Test'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(soundService.playCallCount, 1);
      expect(soundService.lastPlayedSound, NotificationSound.ping);
    });
  });

  group('Edge cases', () {
    testWidgets('section renders without crashing', (tester) async {
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.byType(CcSwitch), findsWidgets);
    });

    testWidgets('section renders when globally disabled', (tester) async {
      final prefs = _FakeNotificationPreferences(globalEnabled: false);

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pump();

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('Enable notifications'), findsOneWidget);
    });
  });

  group('Muted repositories', () {
    Repo repo(String name) => Repo(
      id: name,
      name: name,
      path: '/src/$name',
      remoteOwner: 'acme',
      remoteName: name,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    testWidgets('counts mutes against the workspace repositories', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences();
      prefs.mutedRepos.add('acme/api');

      await tester.pumpWidget(
        _buildSection(
          prefs: prefs,
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWorkspaceId('ws-1'),
            ),
            reposForWorkspaceProvider(
              'ws-1',
            ).overrideWith((ref) => Stream.value([repo('api'), repo('web')])),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1 of 2 muted'), findsOneWidget);
    });

    testWidgets('without repositories it falls back to the plain count', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences();
      prefs.mutedRepos.add('acme/api');

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pumpAndSettle();

      expect(find.text('1 repository muted'), findsOneWidget);
    });
  });

  group('Dependent rows', () {
    CcTextField timeField(WidgetTester tester, int index) =>
        tester.widget<CcTextField>(find.byType(CcTextField).at(index));

    testWidgets('quiet hours times stay in view, disabled, while it is off', (
      tester,
    ) async {
      await tester.pumpWidget(_buildSection());
      await tester.pumpAndSettle();

      expect(find.text('Hours'), findsOneWidget);
      expect(find.byType(CcTextField), findsNWidgets(2));
      expect(timeField(tester, 0).enabled, isFalse);
      expect(timeField(tester, 1).enabled, isFalse);
    });

    testWidgets('quiet hours times can be edited while it is on', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences()
        ..quietHours = const QuietHoursConfig(
          enabled: true,
          start: TimeOfDay(hour: 22, minute: 0),
          end: TimeOfDay(hour: 8, minute: 0),
        );

      await tester.pumpWidget(_buildSection(prefs: prefs));
      await tester.pumpAndSettle();

      expect(timeField(tester, 0).enabled, isTrue);
      expect(timeField(tester, 1).enabled, isTrue);
    });

    testWidgets('no sound leaves volume and test in view, disabled', (
      tester,
    ) async {
      final prefs = _FakeNotificationPreferences()
        ..sound = NotificationSound.none;
      final soundService = _FakeNotificationSoundService();

      await tester.pumpWidget(
        _buildSection(prefs: prefs, soundService: soundService),
      );
      await tester.pumpAndSettle();

      expect(find.text('Volume'), findsOneWidget);
      expect(tester.widget<CcSlider>(find.byType(CcSlider)).onChanged, isNull);
      await tester.ensureVisible(find.text('Test'));
      await tester.pump();
      await tester.tap(find.text('Test'), warnIfMissed: false);
      await tester.pump();
      expect(soundService.playCallCount, 0);
    });
  });

  group('Semantics', () {
    testWidgets('a row switch is named by the row title', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_buildSection());
      await tester.pump();

      // The master switch is the first one; its row title sits beside it in a
      // separate node, so the name has to be on the switch itself.
      expect(
        tester.getSemantics(find.byType(CcSwitch).first),
        isSemantics(
          label: 'Enable notifications',
          hasToggledState: true,
          isToggled: true,
        ),
      );
      handle.dispose();
    });
  });
}
