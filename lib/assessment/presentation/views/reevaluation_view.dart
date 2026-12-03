import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';
import '../../../shared/presentation/components/justification_dialog.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/reevaluation_bloc.dart';
import '../../domain/models/reevaluation_candidate.dart';

// T60 · Reevaluación de un resultado aprobado (US37): el senior ordena que el Estudiante demuestre la habilidad otra vez.
class ReevaluationView extends StatelessWidget {
  const ReevaluationView({super.key});

  Future<void> _order(BuildContext context, ReevaluationCandidate candidate) async {
    final bloc = context.read<ReevaluationBloc>();
    final l10n = context.l10n;
    final justification = await showDialog<String>(
      context: context,
      builder: (_) => JustificationDialog(
        title: l10n.reevaluateSkill(skillLabel(candidate.skillTag)),
        description: l10n.reevaluateDescription,
        confirmLabel: l10n.orderAction,
        maxLength: ReevaluationCandidate.justificationMaxLength,
      ),
    );
    if (justification != null) bloc.add(ReevaluationOrdered(candidate, justification));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reevaluateResults)),
      body: BlocConsumer<ReevaluationBloc, ReevaluationState>(
        listenWhen: (previous, current) =>
            current is ReevaluationLoaded && (current.notice != null || current.error != null),
        listener: (context, state) {
          if (state is ReevaluationLoaded) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.notice ?? state.error!)));
          }
        },
        builder: (context, state) {
          void reload() => context.read<ReevaluationBloc>().add(const ReevaluationsRequested());
          return switch (state) {
            ReevaluationLoading() => const LoadingView(),
            ReevaluationForbidden() => MessageView(
                icon: Icons.lock_outline,
                title: l10n.seniorOnlyTitle,
                message: l10n.reevaluationForbiddenMessage,
              ),
            ReevaluationError(:final message) => MessageView(
                icon: Icons.cloud_off_outlined,
                title: l10n.resultsLoadError,
                message: message,
                actionLabel: l10n.retry,
                onAction: reload,
              ),
            final ReevaluationLoaded loaded => RefreshIndicator(
                onRefresh: () async => reload(),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  children: [
                    Text(
                      l10n.reevaluationIntro,
                      style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    if (loaded.candidates.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          l10n.noResultsToReevaluate,
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    for (final c in loaded.candidates)
                      _CandidateTile(
                        candidate: c,
                        busy: loaded.busyKey == c.key,
                        locked: loaded.busyKey != null,
                        onOrder: () => _order(context, c),
                      ),
                  ],
                ),
              ),
          };
        },
      ),
    );
  }
}

class _CandidateTile extends StatelessWidget {
  final ReevaluationCandidate candidate;
  final bool busy; // este resultado se está enviando
  final bool locked; // hay otro envío en curso
  final VoidCallback onOrder;

  const _CandidateTile({
    required this.candidate,
    required this.busy,
    required this.locked,
    required this.onOrder,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final details = [
      candidate.kindLabel,
      if (candidate.resolvedAt != null) shortDate(candidate.resolvedAt),
      if (candidate.approvedByName != null && candidate.approvedByName!.isNotEmpty)
        l10n.approvedBy(candidate.approvedByName!),
    ].join(' · ');
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(skillLabel(candidate.skillTag), style: text.titleSmall),
            const SizedBox(height: 4),
            Text(details, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            if (busy)
              SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2, semanticsLabel: l10n.sending),
              )
            else
              // El botón nombra la habilidad para que no haya varios "Order reevaluation" iguales
              OutlinedButton(
                onPressed: locked ? null : onOrder,
                child: Text(
                  l10n.orderReevaluation,
                  semanticsLabel: l10n.reevaluateSkill(skillLabel(candidate.skillTag)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
