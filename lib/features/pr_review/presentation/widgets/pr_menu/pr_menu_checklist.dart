import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// One row a [PrMenuChecklist] can tick.
@immutable
class PrMenuChecklistOption {
  /// Creates a [PrMenuChecklistOption].
  const PrMenuChecklistOption({
    required this.key,
    required this.label,
    this.searchText,
    this.leading,
    this.group,
    this.locked = false,
  });

  /// What the selection holds for this row.
  final String key;

  /// The row's text.
  final String label;

  /// Extra words the search matches (a login behind a display name).
  final String? searchText;

  /// A leading mark drawn in the row's label color (a colour dot, an avatar).
  final Widget Function(Color color)? leading;

  /// The heading this row sits under while unticked at open; null rows come
  /// last, under no heading.
  final String? group;

  /// Ticked and fixed: a code owner the forge requested.
  final bool locked;
}

/// A searchable checklist for a [CcMenuItem.panel]: the rows ticked when it
/// opened first, then each of [groupOrder]'s groups under its heading, then
/// the rest. Typing filters every row into one flat list. Ticking never
/// reorders, so a row does not jump from under the pointer.
///
/// The choice is saved when the panel closes, the way the rail's pickers save
/// on close: [onDone] gets the final selection once, from `dispose`, and
/// works out the change itself.
class PrMenuChecklist extends StatefulWidget {
  /// Creates a [PrMenuChecklist].
  const PrMenuChecklist({
    super.key,
    required this.options,
    required this.initial,
    required this.hint,
    required this.emptyLabel,
    required this.onDone,
    this.groupOrder = const [],
    this.loading = false,
  });

  /// Every row that can be ticked.
  final List<PrMenuChecklistOption> options;

  /// The keys ticked as the panel opens.
  final Set<String> initial;

  /// The search field's hint.
  final String hint;

  /// Shown when nothing matches.
  final String emptyLabel;

  /// Receives the selection as the panel closes.
  final ValueChanged<Set<String>> onDone;

  /// The headings of the unticked groups, in order.
  final List<String> groupOrder;

  /// Whether the options are still loading.
  final bool loading;

  @override
  State<PrMenuChecklist> createState() => _PrMenuChecklistState();
}

class _PrMenuChecklistState extends State<PrMenuChecklist> {
  final TextEditingController _query = TextEditingController();
  final FocusNode _field = FocusNode(debugLabel: 'PrMenuChecklist.search');
  late final Set<String> _opened = {...widget.initial};
  late final Set<String> _selected = {...widget.initial};

  @override
  void dispose() {
    widget.onDone(Set.unmodifiable(_selected));
    _query.dispose();
    _field.dispose();
    super.dispose();
  }

  void _toggle(PrMenuChecklistOption option) {
    if (option.locked) {
      return;
    }
    setState(() {
      if (!_selected.remove(option.key)) {
        _selected.add(option.key);
      }
    });
  }

  Widget _row(PrMenuChecklistOption o) => CcMenuPanelRow(
    key: ValueKey(o.key),
    showCheckGutter: true,
    item: CcMenuItem(
      label: o.label,
      leading: o.leading,
      selected: _selected.contains(o.key) || o.locked,
      enabled: !o.locked,
      onSelected: () => _toggle(o),
    ),
  );

  List<Widget> _rows() {
    final q = _query.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      return [
        for (final o in widget.options)
          if (o.label.toLowerCase().contains(q) ||
              (o.searchText?.toLowerCase().contains(q) ?? false))
            _row(o),
      ];
    }
    final rows = <Widget>[
      for (final o in widget.options)
        if (_opened.contains(o.key) || o.locked) _row(o),
    ];
    bool rest(PrMenuChecklistOption o) => !_opened.contains(o.key) && !o.locked;
    for (final group in widget.groupOrder) {
      final members = [
        for (final o in widget.options)
          if (rest(o) && o.group == group) o,
      ];
      if (members.isEmpty) {
        continue;
      }
      rows
        ..add(CcMenuPanelSeparator.section(group))
        ..addAll(members.map(_row));
    }
    final ungrouped = [
      for (final o in widget.options)
        if (rest(o) && !widget.groupOrder.contains(o.group)) o,
    ];
    if (ungrouped.isNotEmpty && rows.isNotEmpty) {
      rows.add(const CcMenuPanelSeparator.divider());
    }
    rows.addAll(ungrouped.map(_row));
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final rows = widget.loading ? const <Widget>[] : _rows();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CcPanelSearchField(
          controller: _query,
          focusNode: _field,
          hintText: widget.hint,
          onChanged: (_) => setState(() {}),
        ),
        SizedBox(height: 1, child: ColoredBox(color: t.borderSecondary)),
        if (widget.loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Center(child: CcSpinner(size: 16)),
          )
        else if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(
              widget.emptyLabel,
              style: CcTypography.bodySm.copyWith(color: t.textTertiary),
            ),
          )
        else
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                children: rows,
              ),
            ),
          ),
      ],
    );
  }
}
