import 'package:control_center/features/messaging/providers/ide_sidebar_prefs_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The human name of [view] — the cell tooltip, the accessible name and the
/// menu row label all read from here so they can never drift apart.
String ideSidebarViewLabel(AppLocalizations l10n, IdeSidebarView view) =>
    switch (view) {
      IdeSidebarView.general => l10n.ideTabGeneral,
      IdeSidebarView.explorer => l10n.ideTabExplorer,
      IdeSidebarView.sourceControl => l10n.ideTabSourceControl,
      IdeSidebarView.environment => l10n.environmentSectionTitle,
      IdeSidebarView.notes => l10n.ideTabNotes,
      IdeSidebarView.artifacts => l10n.artifactsTabLabel,
      IdeSidebarView.memory => l10n.ideTabMemory,
    };

/// The glyph of [view], shared by its rail cell and its menu row.
IconData viewIcon(IdeSidebarView view) => switch (view) {
  IdeSidebarView.general => AppIcons.layoutDashboard,
  IdeSidebarView.explorer => AppIcons.folderTree,
  IdeSidebarView.sourceControl => AppIcons.gitBranch,
  IdeSidebarView.environment => AppIcons.boxes,
  IdeSidebarView.notes => AppIcons.notebookText,
  IdeSidebarView.artifacts => AppIcons.layoutTemplate,
  IdeSidebarView.memory => AppIcons.brain,
};
