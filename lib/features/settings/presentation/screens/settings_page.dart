import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_page_heading.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_shortcuts.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One subject on a settings page: a heading and the cards under it.
///
/// Most pages have one subject and no heading. A page that holds several
/// (who you are, then the accounts you connect) names each one after the
/// first, and a link that is about one of them opens the page there.
@immutable
class SettingsSubject {
  /// Creates a [SettingsSubject].
  const SettingsSubject({
    this.id,
    this.heading,
    this.sections = const [],
    this.slot,
  }) : assert(id == null || heading != null, 'An addressable subject is named');

  /// What a `?section=` link calls this subject (`SettingsNavSection.id`).
  /// Null for a subject nothing links to.
  final String? id;

  /// The heading above the cards. Left out, like the subject, when it has no
  /// card to show.
  final SettingsPageHeading? heading;

  /// The subject's own cards, in scroll order.
  final List<Widget> sections;

  /// The contribution slot whose cards follow [sections], when it has one.
  final SettingsSlot? slot;
}

/// Shared scaffold for a settings sub-page: keyboard shortcuts + a titled,
/// scrollable column of section cards with consistent 16px spacing.
///
/// Naming a slot opts the page into feature contributions: whatever other
/// features registered for that slot is appended after the subject's own
/// cards. Doing it here rather than in each screen is what keeps the screens
/// from importing the features — a page declares that it accepts cards, not
/// which ones. A contribution whose [SettingsSectionContribution.visible]
/// answers false is left out, so it leaves no gap between its neighbours.
class SettingsPage extends ConsumerWidget {
  /// Creates a one-subject [SettingsPage].
  SettingsPage({
    super.key,
    required this.title,
    this.subtitle,
    required List<Widget> sections,
    this.actions,
    SettingsSlot? slot,
  }) : subjects = [SettingsSubject(sections: sections, slot: slot)],
       openAt = null;

  /// Creates a [SettingsPage] that holds several [subjects], opened at the
  /// one whose id is [openAt] when a link asked for it.
  const SettingsPage.subjects({
    super.key,
    required this.title,
    this.subtitle,
    required this.subjects,
    this.actions,
    this.openAt,
  });

  /// Page title shown in the header.
  final String title;

  /// One-line description shown under the title.
  final String? subtitle;

  /// Optional actions rendered at the right of the title/subtitle row (e.g. a
  /// page-level "new" button), matching [PageWrapper.actions].
  final List<Widget>? actions;

  /// The page's subjects, in scroll order.
  final List<SettingsSubject> subjects;

  /// The [SettingsSubject.id] the page opens at instead of its top. The
  /// subjects above stay one scroll away. Ignored when no shown subject has
  /// that id.
  final String? openAt;

  static const double _gap = 16;
  static const double _side = 24;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registry = ref.watch(settingsRegistryProvider);
    final items = <Widget>[];
    int? anchor;
    for (final subject in subjects) {
      final slot = subject.slot;
      final cards = [
        ...subject.sections,
        if (slot != null)
          for (final section in registry.sectionsFor(slot))
            if (section.visible?.call(ref) ?? true)
              Builder(
                key: ValueKey('settings-section:${section.id}'),
                builder: section.builder,
              ),
      ];
      if (cards.isEmpty) {
        continue;
      }
      if (subject.id != null && subject.id == openAt) {
        anchor = items.length;
      }
      items
        ..addAll([?subject.heading])
        ..addAll(cards);
    }

    return SettingsShortcuts(
      child: PageWrapper(
        title: title,
        subtitle: subtitle,
        actions: actions,
        child: anchor == null || anchor == 0
            ? ListView.separated(
                padding: const EdgeInsets.fromLTRB(_side, 8, _side, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: _gap),
                itemBuilder: (context, index) => items[index],
              )
            : _AnchoredList(
                // A link to another subject of the page it is already on is
                // a fresh scroll position, not the old one against a new
                // anchor.
                key: ValueKey(openAt),
                above: items.sublist(0, anchor),
                from: items.sublist(anchor),
              ),
      ),
    );
  }
}

/// The cards above a subject, then that subject and everything after it,
/// with the scroll starting at the subject.
///
/// Two slivers, so the second can be where the scroll starts. Opening at the
/// heading by scrolling to it would land wrong: the cards above are still
/// loading when the page opens and push it down as they fill in. Making its
/// sliver the centre of the viewport puts the heading at offset zero and
/// everything above it at negative offsets, so what is above can grow without
/// moving what the reader came for.
class _AnchoredList extends StatelessWidget {
  const _AnchoredList({super.key, required this.above, required this.from});

  final List<Widget> above;
  final List<Widget> from;

  static const _anchorKey = ValueKey<String>('settings-page.anchor');

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      center: _anchorKey,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            SettingsPage._side,
            8,
            SettingsPage._side,
            0,
          ),
          // One box, not a list: a sliver above the centre lays its children
          // out bottom-up, which would reverse a list of cards.
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final card in above) ...[
                  card,
                  const SizedBox(height: SettingsPage._gap),
                ],
              ],
            ),
          ),
        ),
        SliverPadding(
          key: _anchorKey,
          padding: const EdgeInsets.fromLTRB(
            SettingsPage._side,
            0,
            SettingsPage._side,
            24,
          ),
          sliver: SliverList.separated(
            itemCount: from.length,
            separatorBuilder: (_, _) =>
                const SizedBox(height: SettingsPage._gap),
            itemBuilder: (context, index) => from[index],
          ),
        ),
      ],
    );
  }
}
