/// Shared settings layout vocabulary on `cc_ui` tokens only.
///
/// Layers (add only what the surface needs): `SettingsPage` → `SectionCard` →
/// optional `SettingsGroup` (never nested cards) → one of `SettingsField`,
/// `SettingsToggle`, or `SettingsEntityRow` (collapsed by default). A page
/// that holds two subjects names the second with a `SettingsPageHeading`
/// between its cards.
///
/// Rules: open with `SettingsSummary`; a card's rare controls go in a
/// `SettingsAdvanced` as its last row (it badges non-defaults); rows that need
/// the row above them hang in a `SettingsDependents`; a setting that cannot be
/// used here is shown through `SettingsUnavailable` with the reason, not
/// hidden; long lists use `SettingsFilterBar`; unit-save forms use
/// `SettingsSaveBar`.
library;

export 'package:control_center/features/settings/presentation/widgets/kit/settings_advanced.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_copy_field.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_dependents.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_disclosure.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_entity_row.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_field.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_filter_bar.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_group.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_hover_reveal.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_key_value_editor.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_key_value_pair.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_meta_fact.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_page_heading.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_rail.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_restore_defaults_button.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_save_bar.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_summary.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_toggle.dart';
export 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
