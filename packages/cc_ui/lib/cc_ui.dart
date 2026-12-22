/// Control Center design system.
///
/// Tokens, theme, foundation primitives and components — built on
/// `package:flutter/widgets.dart` with no Material or Cupertino
/// dependency. Consumers import only this barrel:
///
/// ```dart
/// import 'package:cc_ui/cc_ui.dart';
/// ```
///
/// Public API is exported here; everything under `src/` is private.
library;

// Fuzzy ranking (also importable on its own as `package:cc_ui/fuzzy.dart`,
// which pulls in no Flutter).
export 'package:cc_ui/fuzzy.dart';
// Components.
export 'package:cc_ui/src/components/cc_alert.dart';
export 'package:cc_ui/src/components/cc_autocomplete.dart';
export 'package:cc_ui/src/components/cc_avatar.dart';
export 'package:cc_ui/src/components/cc_badge.dart';
export 'package:cc_ui/src/components/cc_banner.dart';
export 'package:cc_ui/src/components/cc_breadcrumb.dart';
export 'package:cc_ui/src/components/cc_button.dart';
export 'package:cc_ui/src/components/cc_card.dart';
export 'package:cc_ui/src/components/cc_checkbox.dart';
export 'package:cc_ui/src/components/cc_chip.dart';
export 'package:cc_ui/src/components/cc_color_tag.dart';
export 'package:cc_ui/src/components/cc_config_row.dart';
export 'package:cc_ui/src/components/cc_diagram.dart';
export 'package:cc_ui/src/components/cc_dialog.dart';
export 'package:cc_ui/src/components/cc_divider.dart';
export 'package:cc_ui/src/components/cc_empty_state.dart';
export 'package:cc_ui/src/components/cc_fade_edges.dart';
export 'package:cc_ui/src/components/cc_filter_menu.dart';
export 'package:cc_ui/src/components/cc_gauge.dart';
export 'package:cc_ui/src/components/cc_goal_card.dart';
export 'package:cc_ui/src/components/cc_hit_target.dart';
export 'package:cc_ui/src/components/cc_icon.dart';
export 'package:cc_ui/src/components/cc_icon_button.dart';
export 'package:cc_ui/src/components/cc_icons.dart';
export 'package:cc_ui/src/components/cc_image_fade.dart';
export 'package:cc_ui/src/components/cc_image_viewer.dart';
export 'package:cc_ui/src/components/cc_kbd.dart';
export 'package:cc_ui/src/components/cc_link_text.dart';
export 'package:cc_ui/src/components/cc_marquee_text.dart';
export 'package:cc_ui/src/components/cc_menu.dart';
export 'package:cc_ui/src/components/cc_multi_select.dart';
export 'package:cc_ui/src/components/cc_popover.dart';
export 'package:cc_ui/src/components/cc_progress_bar.dart';
export 'package:cc_ui/src/components/cc_radio.dart';
export 'package:cc_ui/src/components/cc_resizable.dart';
export 'package:cc_ui/src/components/cc_scramble_text.dart';
export 'package:cc_ui/src/components/cc_scroll_area.dart';
export 'package:cc_ui/src/components/cc_scrollbar.dart';
export 'package:cc_ui/src/components/cc_segmented_toggle.dart';
export 'package:cc_ui/src/components/cc_select.dart';
export 'package:cc_ui/src/components/cc_shimmer_text.dart';
export 'package:cc_ui/src/components/cc_sidebar.dart';
export 'package:cc_ui/src/components/cc_sidebar_branch.dart';
export 'package:cc_ui/src/components/cc_sidebar_group.dart';
export 'package:cc_ui/src/components/cc_sidebar_item.dart';
export 'package:cc_ui/src/components/cc_sidebar_toolbar.dart';
export 'package:cc_ui/src/components/cc_slider.dart';
export 'package:cc_ui/src/components/cc_spinner.dart';
export 'package:cc_ui/src/components/cc_status_tag.dart';
export 'package:cc_ui/src/components/cc_swipe_actions.dart';
export 'package:cc_ui/src/components/cc_switch.dart';
export 'package:cc_ui/src/components/cc_tab_view.dart';
export 'package:cc_ui/src/components/cc_tabs.dart';
export 'package:cc_ui/src/components/cc_text_area.dart';
export 'package:cc_ui/src/components/cc_text_context_menu.dart';
export 'package:cc_ui/src/components/cc_text_field.dart';
export 'package:cc_ui/src/components/cc_text_form_field.dart';
export 'package:cc_ui/src/components/cc_tile.dart';
export 'package:cc_ui/src/components/cc_toaster.dart';
export 'package:cc_ui/src/components/cc_tooltip.dart';
export 'package:cc_ui/src/components/cc_truncated_text.dart';
export 'package:cc_ui/src/components/cc_type_to_confirm.dart';
// Foundation.
export 'package:cc_ui/src/foundation/cc_browser_text_menu.dart';
export 'package:cc_ui/src/foundation/cc_collapsible.dart';
export 'package:cc_ui/src/foundation/cc_component_tokens.dart';
export 'package:cc_ui/src/foundation/cc_decimal_input.dart';
export 'package:cc_ui/src/foundation/cc_depth_switcher.dart';
export 'package:cc_ui/src/foundation/cc_elevation.dart';
export 'package:cc_ui/src/foundation/cc_fluid_hover.dart';
export 'package:cc_ui/src/foundation/cc_focus_keeper.dart';
export 'package:cc_ui/src/foundation/cc_focus_trap.dart';
export 'package:cc_ui/src/foundation/cc_motion.dart';
export 'package:cc_ui/src/foundation/cc_native_text_menu.dart';
export 'package:cc_ui/src/foundation/cc_overlay_anchor.dart';
export 'package:cc_ui/src/foundation/cc_panel_search_field.dart';
export 'package:cc_ui/src/foundation/cc_row_reveal.dart';
export 'package:cc_ui/src/foundation/cc_swipe_to_dismiss.dart';
export 'package:cc_ui/src/foundation/cc_tappable.dart';
export 'package:cc_ui/src/foundation/cc_text_selection_gestures.dart';
export 'package:cc_ui/src/foundation/cc_typography.dart';
// Primitives.
export 'package:cc_ui/src/primitives/focus_modality.dart';
export 'package:cc_ui/src/primitives/focus_ring.dart';
export 'package:cc_ui/src/primitives/image_fade.dart'
    show ImageFade, ImageFadeErrorBuilder;
// Theme.
export 'package:cc_ui/src/theme/cc_font_registry.dart';
export 'package:cc_ui/src/theme/cc_fonts.dart';
export 'package:cc_ui/src/theme/cc_script_fonts.dart';
export 'package:cc_ui/src/theme/cc_strings.dart';
export 'package:cc_ui/src/theme/cc_theme.dart';
// Tokens.
export 'package:cc_ui/src/tokens/app_radii.dart';
export 'package:cc_ui/src/tokens/app_shadows.dart';
export 'package:cc_ui/src/tokens/app_spacing.dart';
export 'package:cc_ui/src/tokens/design_system_palette.dart';
export 'package:cc_ui/src/tokens/design_system_tokens.dart';
