import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/presentation/components/justification_dialog.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/components/status_chip.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/supervision_bloc.dart';
import '../../domain/models/platform_metrics.dart';
import '../../domain/models/verifier_reliability.dart';

// T62 · Supervisión de Verificadores (US38): suspender a quien tiene baja confiabilidad o reactivarlo.
class SupervisionView extends StatelessWidget {
  const SupervisionView({super.key});

  Future<void> _suspend(BuildContext context, VerifierMetric verifier) async {
    final bloc = context.read<SupervisionBloc>();
    final l10n = context.l10n;
    final justification = await showDialog<String>(
      context: context,
      builder: (_) => JustificationDialog(
        title: l10n.suspendVerifier(verifier.displayName),
        description: l10n.suspendDescription,
        confirmLabel: l10n.suspendAction,
        maxLength: VerifierMetric.justificationMaxLength,
        destructive: true,
      ),
    );
    if (justification != null) bloc.add(VerifierSuspended(verifier.verifierUserId, justification));
  }

  Future<void> _reinstate(BuildContext context, VerifierMetric verifier) async {
    final bloc = context.read<SupervisionBloc>();
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.reinstateVerifier(verifier.displayName)),
        content: Text(l10n.reinstateDescription),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.reinstateAction)),
        ],
      ),
    );
    if (confirmed == true) bloc.add(VerifierReinstated(verifier.verifierUserId));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.superviseVerifiers)),
      body: BlocConsumer<SupervisionBloc, SupervisionState>(
        listenWhen: (previous, current) =>
            current is SupervisionLoaded && (current.notice != null || current.error != null),
        listener: (context, state) {
          if (state is SupervisionLoaded) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.notice ?? state.error!)));
          }
        },
        builder: (context, state) {
          void reload() => context.read<SupervisionBloc>().add(const SupervisionRequested());
          return switch (state) {
            SupervisionLoading() => const LoadingView(),
            SupervisionForbidden() => MessageView(
                icon: Icons.lock_outline,
                title: l10n.seniorOnlyTitle,
                message: l10n.supervisionForbiddenMessage,
              ),
            SupervisionError(:final message) => MessageView(
                icon: Icons.cloud_off_outlined,
                title: l10n.verifiersLoadError,
                message: message,
                actionLabel: l10n.retry,
                onAction: reload,
              ),
            final SupervisionLoaded loaded => RefreshIndicator(
                onRefresh: () async => reload(),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  children: [
                    Text(
                      l10n.supervisionIntro(VerifierMetric.suspensionThreshold),
                      style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    if (loaded.verifiers.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          l10n.noOtherVerifiers,
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    for (final v in loaded.verifiers)
                      _VerifierTile(
                        verifier: v,
                        busy: loaded.busyUserId == v.verifierUserId,
                        locked: loaded.busyUserId != null,
                        onSuspend: () => _suspend(context, v),
                        onReinstate: () => _reinstate(context, v),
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

class _VerifierTile extends StatelessWidget {
  final VerifierMetric verifier;
  final bool busy; // este Verificador se está guardando
  final bool locked; // hay otro guardado en curso
  final VoidCallback onSuspend;
  final VoidCallback onReinstate;

  const _VerifierTile({
    required this.verifier,
    required this.busy,
    required this.locked,
    required this.onSuspend,
    required this.onReinstate,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final onTime = verifier.onTimePercent;
    final details = [
      l10n.reliabilityScore(verifier.score),
      l10n.rankLabel(rankName(verifier.rank)),
      l10n.casesCount(verifier.resolvedCasesCount),
      if (onTime != null) l10n.onTimePercent(onTime),
    ].join(' · ');
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(verifier.displayName, style: text.titleSmall)),
                if (verifier.suspended)
                  StatusChip(
                    l10n.availabilitySuspended,
                    color: AppColors.error,
                    container: AppColors.errorContainer,
                    icon: Icons.block,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(details, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            if (busy)
              SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2, semanticsLabel: l10n.sending),
              )
            else if (verifier.suspended)
              // Cada botón nombra al Verificador: "Reinstate Ana" / "Suspend Ana"
              OutlinedButton(
                onPressed: locked ? null : onReinstate,
                child: Text(l10n.reinstateAction, semanticsLabel: l10n.reinstateVerifier(verifier.displayName)),
              )
            else if (verifier.canBeSuspended)
              OutlinedButton(
                onPressed: locked ? null : onSuspend,
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
                child: Text(l10n.suspendAction, semanticsLabel: l10n.suspendVerifier(verifier.displayName)),
              )
            else
              Text(
                l10n.cannotSuspend(VerifierMetric.suspensionThreshold),
                style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
          ],
        ),
      ),
    );
  }
}
