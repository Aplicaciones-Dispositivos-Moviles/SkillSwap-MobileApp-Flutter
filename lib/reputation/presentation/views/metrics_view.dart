import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../assessment/application/bloc/reevaluation_bloc.dart';
import '../../../assessment/application/bloc/review_deadline_bloc.dart';
import '../../../assessment/presentation/views/reevaluation_view.dart';
import '../../../assessment/presentation/views/review_deadline_view.dart';
import '../../../l10n/l10n.dart';
import '../../../moderation/application/bloc/disputes_bloc.dart';
import '../../../moderation/presentation/views/disputes_view.dart';
import '../../../service_locator.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/metrics_bloc.dart';
import '../../application/bloc/supervision_bloc.dart';
import '../../domain/models/platform_metrics.dart';
import 'supervision_view.dart';

// T64 · Mock-up 29 "Métricas" (WF-41): demanda de habilidades, tasa de aprobación y mejores Verificadores.
class MetricsView extends StatelessWidget {
  const MetricsView({super.key});

  static const goal = 0.70; // meta de aprobación que marca la línea punteada

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navMetrics, style: text.headlineSmall)),
      body: BlocBuilder<MetricsBloc, MetricsState>(
        builder: (context, state) {
          void reload() => context.read<MetricsBloc>().add(MetricsRequested(days: state.days));
          return switch (state) {
            MetricsInitial() || MetricsLoading() => const LoadingView(),
            MetricsForbidden() => MessageView(
                icon: Icons.lock_outline,
                title: l10n.seniorOnlyTitle,
                message: l10n.metricsForbiddenMessage,
              ),
            MetricsError(:final message) => MessageView(
                icon: Icons.cloud_off_outlined,
                title: l10n.metricsLoadError,
                message: message,
                actionLabel: l10n.retry,
                onAction: reload,
              ),
            final MetricsLoaded loaded => RefreshIndicator(
                onRefresh: () async => reload(),
                child: _MetricsContent(loaded),
              ),
          };
        },
      ),
    );
  }
}

class _MetricsContent extends StatelessWidget {
  final MetricsLoaded state;

  const _MetricsContent(this.state);

  // T62 · Supervisión de Verificadores (suspender o reactivar)
  void _openSupervision(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<SupervisionBloc>()..add(const SupervisionRequested()),
          child: const SupervisionView(),
        ),
      ),
    );
  }

  // T60 · Reevaluación de resultados aprobados
  void _openReevaluation(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<ReevaluationBloc>()..add(const ReevaluationsRequested()),
          child: const ReevaluationView(),
        ),
      ),
    );
  }

  // US34 · Disputas por certificados sospechosos asignadas al Verificador
  void _openDisputes(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<DisputesBloc>()..add(const DisputesRequested()),
          child: const DisputesView(),
        ),
      ),
    );
  }

  // US39 · Plazo de actividad de los casos de cada plan
  void _openReviewDeadline(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<ReviewDeadlineBloc>()..add(const ReviewDeadlinesRequested()),
          child: const ReviewDeadlineView(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final skills = state.demand.topSkills.take(5).toList();
    final maxPaths = skills.isEmpty ? 1 : skills.map((s) => s.pathCount).reduce((a, b) => a > b ? a : b);
    final approval = state.difficulty.skills.take(5).toList();
    final best = state.verifiers.where((v) => !v.suspended).take(3).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
      children: [
        Align(alignment: Alignment.centerLeft, child: _PeriodSelector(days: state.days)),
        const SizedBox(height: 28),
        _SectionTitle(l10n.mostDemandedSkills, l10n.pathsPerSkill),
        if (skills.isEmpty) _Empty(l10n.noPathsInPeriod),
        for (final s in skills)
          _BarRow(label: s.skillName, value: s.pathCount / maxPaths, trailing: '${s.pathCount}'),
        const SizedBox(height: 28),
        _SectionTitle(
          l10n.approvalRateBySkill,
          l10n.approvalRateSubtitle((MetricsView.goal * 100).round()),
        ),
        if (approval.isEmpty) _Empty(l10n.notEnoughAttempts),
        for (final s in approval)
          _BarRow(
            label: s.skillName,
            value: s.approvalRate,
            trailing: '${(s.approvalRate * 100).round()}%',
            goal: MetricsView.goal,
          ),
        const SizedBox(height: 28),
        Semantics(header: true, child: Text(l10n.topVerifiers, style: text.titleMedium)),
        const SizedBox(height: 12),
        if (best.isEmpty)
          _Empty(l10n.noVerifiersWithCases)
        else
          Card(
            child: Column(
              children: [
                for (var i = 0; i < best.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
                  _VerifierRow(position: i + 1, verifier: best[i]),
                ],
              ],
            ),
          ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => _openSupervision(context),
          icon: const Icon(Icons.admin_panel_settings_outlined),
          label: Text(l10n.superviseVerifiers),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _openReevaluation(context),
          icon: const Icon(Icons.fact_check_outlined),
          label: Text(l10n.reevaluateResults),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _openReviewDeadline(context),
          icon: const Icon(Icons.timer_outlined),
          label: Text(l10n.reviewDeadlineTitle),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _openDisputes(context),
          icon: const Icon(Icons.gavel_outlined),
          label: Text(l10n.pendingDisputes),
        ),
      ],
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final int days;

  const _PeriodSelector({required this.days});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.periodSemantics,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.neutralBorder),
          borderRadius: BorderRadius.circular(999),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: days,
            icon: const Icon(Icons.expand_more),
            items: [
              for (final value in const [7, 30, 90])
                DropdownMenuItem(value: value, child: _PeriodLabel(l10n.lastDays(value))),
            ],
            onChanged: (value) {
              if (value != null) context.read<MetricsBloc>().add(MetricsRequested(days: value));
            },
          ),
        ),
      ),
    );
  }
}

class _PeriodLabel extends StatelessWidget {
  final String label;

  const _PeriodLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.calendar_today_outlined, size: 18),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionTitle(this.title, this.subtitle);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(header: true, child: Text(title, style: text.titleMedium)),
          const SizedBox(height: 2),
          Text(subtitle, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

// Una fila: nombre, barra (0 a 1) y valor; [goal] dibuja la línea punteada de la meta.
class _BarRow extends StatelessWidget {
  final String label;
  final double value;
  final String trailing;
  final double? goal;

  const _BarRow({required this.label, required this.value, required this.trailing, this.goal});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // La barra es gráfica: el lector de pantalla lee "SQL: 72%"
    return Semantics(
      label: '$label: $trailing',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(flex: 5, child: Text(label, style: text.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Expanded(
              flex: 4,
              child: LayoutBuilder(
                builder: (context, box) => SizedBox(
                  height: 14,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        height: 8,
                        decoration: BoxDecoration(color: AppColors.neutralSurface, borderRadius: BorderRadius.circular(4)),
                      ),
                      Container(
                        height: 8,
                        width: box.maxWidth * value.clamp(0, 1),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
                      ),
                      if (goal != null)
                        Positioned(left: box.maxWidth * goal! - 1, top: 0, bottom: 0, child: const _DashedLine()),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text(trailing, textAlign: TextAlign.right, style: text.titleSmall),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (_) => Container(width: 2, height: 2.5, margin: const EdgeInsets.only(bottom: 1), color: AppColors.textPrimary),
      ),
    );
  }
}

class _VerifierRow extends StatelessWidget {
  final int position;
  final VerifierMetric verifier;

  const _VerifierRow({required this.position, required this.verifier});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final onTime = verifier.onTimePercent;
    final details = [
      l10n.reliabilityScore(verifier.score),
      l10n.casesCount(verifier.resolvedCasesCount),
      if (onTime != null) l10n.onTimePercent(onTime),
    ].join(' · ');
    return MergeSemantics(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          radius: 16,
          backgroundColor: position == 1 ? AppColors.warningContainer : AppColors.neutralSurface,
          child: Text(
            '$position',
            semanticsLabel: l10n.rankPosition(position),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: position == 1 ? AppColors.warning : AppColors.textPrimary,
            ),
          ),
        ),
        title: Text(verifier.displayName, style: text.titleSmall),
        subtitle: Text(details, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final String message;

  const _Empty(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(message, style: const TextStyle(color: AppColors.textSecondary)),
    );
  }
}
