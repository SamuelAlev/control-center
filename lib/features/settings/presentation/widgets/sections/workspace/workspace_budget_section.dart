import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart'
    show BudgetGovernanceService;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/money_format.dart';
import 'package:control_center/core/utils/money_input.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/field_placeholder.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_toggle.dart';
import 'package:control_center/features/settings/providers/workspace_budget_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings → Workspace → Models: the workspace's monthly budget, the only
/// spend ceiling of a workspace. Shows this month's spend against the limit
/// and, for admins, sets or removes the limit and the hold at the limit.
class WorkspaceBudgetSection extends ConsumerStatefulWidget {
  /// Creates a [WorkspaceBudgetSection].
  const WorkspaceBudgetSection({super.key, required this.workspaceId});

  /// The workspace whose budget this shows.
  final String workspaceId;

  @override
  ConsumerState<WorkspaceBudgetSection> createState() =>
      _WorkspaceBudgetSectionState();
}

class _WorkspaceBudgetSectionState
    extends ConsumerState<WorkspaceBudgetSection> {
  final _dollars = TextEditingController();
  int? _shownLimit;
  bool _seeded = false;
  bool _saving = false;

  @override
  void dispose() {
    _dollars.dispose();
    super.dispose();
  }

  /// Puts the stored limit in the field when it changed on the server and
  /// the field still shows the previous one.
  void _sync(WorkspaceBudget budget) {
    final limit = budget.limitMicros;
    if (_seeded && limit == _shownLimit) {
      return;
    }
    final untouched = !_seeded || _dollars.text == _dollarsOf(_shownLimit);
    _seeded = true;
    _shownLimit = limit;
    if (untouched) {
      _dollars.text = _dollarsOf(limit);
    }
  }

  String get _locale => AppLocalizations.of(context).localeName;

  /// The stored limit as the field shows it: exact, never rounded up.
  String _dollarsOf(int? micros) =>
      micros == null ? '' : dollarFieldText(micros, locale: _locale);

  /// The typed limit (digits of any script, the locale's separators), or
  /// null when it is not an amount above zero and up to the ceiling.
  int? get _entered {
    final micros = parseDollarMicros(_dollars.text, locale: _locale);
    if (micros == null || micros <= 0) {
      return null;
    }
    return micros > BudgetGovernanceService.maxLimitMicros ? null : micros;
  }

  Future<void> _save({required int? limitMicros, bool? hardStop}) async {
    setState(() => _saving = true);
    try {
      final stored = await setWorkspaceBudget(
        ref,
        widget.workspaceId,
        limitMicros: limitMicros,
        hardStop: hardStop,
      );
      if (mounted) {
        setState(() {
          _shownLimit = stored.limitMicros;
          _dollars.text = _dollarsOf(stored.limitMicros);
        });
      }
    } on Object catch (error) {
      if (mounted) {
        CcToastScope.of(context).show(
          failureMessage(AppLocalizations.of(context), error),
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = workspaceBudgetProvider(widget.workspaceId);
    final budget = ref.watch(provider);
    // The field is first built with the stored limit in it; later changes
    // arrive outside the build.
    if (!_seeded && budget.value != null) {
      _sync(budget.value!);
    }
    ref.listen(provider, (_, next) {
      if (next.value case final value?) {
        setState(() => _sync(value));
      }
    });
    return SectionCard(
      label: l10n.workspaceBudgetTitle,
      subtitle: Text(l10n.workspaceBudgetDescription),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: budget.when(
          skipLoadingOnReload: true,
          loading: () => FieldPlaceholder(
            text: l10n.loadingEllipsis,
            kind: FieldPlaceholderKind.loading,
          ),
          error: (e, _) => FieldPlaceholder(
            text: failureMessage(l10n, e),
            kind: FieldPlaceholderKind.error,
          ),
          data: _body,
        ),
      ),
    );
  }

  Widget _body(WorkspaceBudget budget) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final locale = Localizations.localeOf(context).toString();
    String money(int micros) => fmtMicros(micros, decimals: 2, locale: locale);
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(widget.workspaceId))?.isAdmin ??
        false;
    final demo = ref.watch(isDemoServerProvider);
    final editable = isAdmin && !demo && !_saving;
    final limit = budget.limitMicros;
    final entered = _entered;
    final note = CcTypography.caption.copyWith(color: t.textTertiary);
    final barColor = budget.blocked
        ? t.danger
        : budget.nearLimit
        ? t.warn
        : t.accent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(
          limit == null
              ? l10n.workspaceBudgetSpentNoLimit(money(budget.spentMicros))
              : l10n.workspaceBudgetSpentOf(
                  money(budget.spentMicros),
                  money(limit),
                  budget.spentPercent,
                ),
          style: CcTypography.bodySm.copyWith(
            color: t.textPrimary,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        if (limit != null)
          CcProgressBar(
            value: budget.spentPercent / 100,
            color: barColor,
            semanticLabel: l10n.workspaceBudgetTitle,
          ),
        if (budget.blocked)
          CcAlert(
            key: const ValueKey('workspace-budget-blocked'),
            variant: CcAlertVariant.danger,
            title: l10n.workspaceBudgetBlockedTitle,
            description: Text(l10n.workspaceBudgetBlockedBody),
          ),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            SizedBox(
              width: 200,
              child: CcTextField(
                key: const ValueKey('workspace-budget-dollars'),
                controller: _dollars,
                label: l10n.workspaceBudgetLimitLabel,
                prefix: const Text(r'$'),
                enabled: editable,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                errorText: _dollars.text.isEmpty || entered != null
                    ? null
                    : l10n.workspaceBudgetLimitInvalid(
                        money(BudgetGovernanceService.maxLimitMicros),
                      ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            CcButton(
              key: const ValueKey('workspace-budget-save'),
              loading: _saving,
              onPressed: editable && entered != null && entered != limit
                  ? () => _save(limitMicros: entered)
                  : null,
              child: Text(l10n.workspaceBudgetSave),
            ),
            if (limit != null)
              CcButton(
                key: const ValueKey('workspace-budget-remove'),
                variant: CcButtonVariant.ghost,
                onPressed: editable ? () => _save(limitMicros: null) : null,
                child: Text(l10n.workspaceBudgetRemove),
              ),
          ],
        ),
        SettingsToggle(
          title: l10n.workspaceBudgetHardStopTitle,
          description: l10n.workspaceBudgetHardStopDescription,
          value: budget.hardStop,
          onChanged: editable && limit != null
              ? (on) => _save(limitMicros: limit, hardStop: on)
              : null,
        ),
        if (demo)
          Text(l10n.demoReadOnlySave, style: note)
        else if (!isAdmin)
          Text(l10n.settingsWorkspaceAdminOnly, style: note),
      ],
    );
  }
}
