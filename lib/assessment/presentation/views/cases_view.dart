import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../iam/application/bloc/session_bloc.dart';
import '../../../l10n/l10n.dart';
import '../../../recognition/application/bloc/wallet_bloc.dart';
import '../../../service_locator.dart';
import '../../../shared/domain/utils/formatters.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/components/status_chip.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/case_review_bloc.dart';
import '../../application/bloc/cases_bloc.dart';
import '../../application/bloc/demonstration_review_bloc.dart';
import '../../application/bloc/final_demonstrations_bloc.dart';
import '../../domain/models/final_demonstration.dart';
import '../../domain/models/verification_case.dart';
import '../../domain/repositories/final_demonstration_repository.dart';
import 'availability_view.dart';
import 'case_review_view.dart';
import 'demonstration_review_view.dart';

// T71 · Mock-up 13 "Inicio del Verificador": disponibilidad, resumen y casos asignados.
class CasesView extends StatelessWidget {
  const CasesView({super.key});

  Future<void> _open(BuildContext context, VerificationCase item) async {
    final bloc = context.read<CasesBloc>();
    final wallet = context.read<WalletBloc>();
    final resolved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<CaseReviewBloc>()..add(CaseReviewRequested(item.id)),
          child: const CaseReviewView(),
        ),
      ),
    );
    // Al resolver un caso se recargan la lista, el saldo y la confiabilidad
    if (resolved == true) {
      bloc.add(const CasesRequested());
      wallet.add(const WalletRequested());
    }
  }

  Future<void> _openDemonstration(BuildContext context, FinalDemonstration item) async {
    final demonstrations = context.read<FinalDemonstrationsBloc>();
    final reviewed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => DemonstrationReviewBloc(repository: getIt<FinalDemonstrationRepository>(), demonstration: item),
          child: const DemonstrationReviewView(),
        ),
      ),
    );
    if (reviewed == true) demonstrations.add(const FinalDemonstrationsRequested());
  }

  void _openAvailability(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(value: context.read<CasesBloc>(), child: const AvailabilityView()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionBloc>().state;
    final username = session is Authenticated ? session.user.greetingName : '';
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 24,
        title: BlocBuilder<CasesBloc, CasesState>(
          builder: (context, state) {
            final rank = state is CasesLoaded ? state.reliability?.rankLabel : null;
            return Semantics(
              header: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.greeting(username), style: text.titleLarge),
                  Text(
                    rank == null ? l10n.verifierRole : l10n.verifierWithRank(rank),
                    style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          },
        ),
        actions: [
          // Avatar with the initials, as in the mock-ups; signing out is in its menu
          PopupMenuButton<void>(
            tooltip: l10n.accountMenu,
            position: PopupMenuPosition.under,
            itemBuilder: (_) => [
              PopupMenuItem<void>(
                onTap: () => context.read<SessionBloc>().add(const SignOutRequested()),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.logout),
                  title: Text(l10n.signOut),
                ),
              ),
            ],
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryContainer,
              child: Text(initialsOf(username), style: text.titleSmall?.copyWith(color: AppColors.primary)),
            ),
          ),
          const SizedBox(width: 24),
        ],
      ),
      body: BlocBuilder<CasesBloc, CasesState>(
        builder: (context, state) {
          void reload() {
            context.read<CasesBloc>().add(const CasesRequested());
            context.read<FinalDemonstrationsBloc>().add(const FinalDemonstrationsRequested());
          }
          return switch (state) {
            CasesInitial() || CasesLoading() => const LoadingView(),
            NotAVerifier() => MessageView(
                icon: Icons.verified_user_outlined,
                title: l10n.notVerifierTitle,
                message: l10n.notVerifierMessage,
                actionLabel: l10n.checkAgain,
                onAction: reload,
              ),
            CasesError(:final message) => MessageView(
                icon: Icons.cloud_off_outlined,
                title: l10n.casesLoadError,
                message: message,
                actionLabel: l10n.retry,
                onAction: reload,
              ),
            final CasesLoaded loaded => RefreshIndicator(
                onRefresh: () async => reload(),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  children: [
                    _AvailabilityCard(
                      loaded,
                      onTap: () => _openAvailability(context),
                      onChanged: (value) => context.read<CasesBloc>().add(AvailabilityChanged(value)),
                    ),
                    const SizedBox(height: 16),
                    _SummaryRow(loaded),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Semantics(header: true, child: Text(l10n.assignedCases, style: text.titleMedium)),
                        ),
                        Text(
                          l10n.pendingCount(loaded.pending.length),
                          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (loaded.cases.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          l10n.noAssignedCases,
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    for (final c in loaded.cases) _CaseCard(item: c, onTap: () => _open(context, c)),
                    _DemonstrationsSection(onOpen: (d) => _openDemonstration(context, d)),
                  ],
                ),
              ),
          };
        },
      ),
    );
  }
}

// Disponibilidad y habilidades que revisa; al tocarla se abre la pantalla de disponibilidad (T72)
class _AvailabilityCard extends StatelessWidget {
  final CasesLoaded state;
  final VoidCallback onTap;
  final ValueChanged<bool> onChanged;

  const _AvailabilityCard(this.state, {required this.onTap, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final profile = state.profile;
    final (label, color, container, icon) = profile.suspended
        ? (l10n.availabilitySuspended, AppColors.error, AppColors.errorContainer, Icons.block)
        : profile.available
            ? (l10n.availabilityAvailable, AppColors.success, AppColors.successContainer, Icons.check_circle)
            : (l10n.availabilityPaused, AppColors.warning, AppColors.warningContainer, Icons.pause_circle);
    // One line as in the mock-ups: state, the first skill and how many more, and a switch to pause or resume.
    // Tapping the text opens the availability screen with every skill.
    final skills = profile.skillTags;
    final secondary = text.bodySmall?.copyWith(color: AppColors.textSecondary);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: MergeSemantics(
              child: Semantics(
                button: true,
                onTapHint: l10n.openAvailabilityHint,
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: container, borderRadius: BorderRadius.circular(12)),
                          child: Icon(icon, color: color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(label, style: text.titleSmall),
                              if (skills.isNotEmpty)
                                // The skill name shortens with "…"; the count of the others is always visible
                                Semantics(
                                  label: skillsSummary(skills),
                                  excludeSemantics: true,
                                  child: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          skillLabel(skills.first),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: secondary,
                                        ),
                                      ),
                                      if (skills.length > 1)
                                        Text(l10n.moreSkills(skills.length - 1), style: secondary),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Switch(
              value: profile.available && !profile.suspended,
              onChanged: profile.suspended || state.updatingAvailability ? null : onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final CasesLoaded state;

  const _SummaryRow(this.state);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(child: _Stat(icon: Icons.toll, color: AppColors.warning, value: '${state.balance ?? 0}', label: 'SkillCredits')),
        const SizedBox(width: 12),
        Expanded(
          child: _Stat(
            icon: Icons.star_rounded,
            color: AppColors.warning,
            value: state.reliability == null ? '—' : '${state.reliability!.score}',
            label: l10n.reliability,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _Stat(
            icon: Icons.check_circle,
            color: AppColors.success,
            // The same count Metrics shows; the profile keeps reviews, not resolved cases
            value: '${state.reliability?.resolvedCasesCount ?? state.profile.reviewCount}',
            label: l10n.resolvedCases,
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;

  const _Stat({required this.icon, required this.color, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // Se lee "SkillCredits: 120" en vez de dos textos sueltos
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(height: 6),
              Text(value, style: text.titleLarge),
              Text(label, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final VerificationCase item;
  final VoidCallback onTap;

  const _CaseCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final due = item.isResolved ? null : dueLabel(item.reviewDueAt);
    final overdue = isOverdue(item.reviewDueAt);
    final approved = item.decision == 'Approved';
    return MergeSemantics(
      child: Semantics(
        button: true,
        onTapHint: l10n.openCaseHint,
        child: Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            if (item.isResolved)
                              StatusChip(
                                approved ? l10n.approved : l10n.rejected,
                                icon: approved ? Icons.check : Icons.close,
                                color: approved ? AppColors.success : AppColors.error,
                                container: approved ? AppColors.successContainer : AppColors.errorContainer,
                              )
                            else if (due != null)
                              StatusChip(
                                due,
                                icon: Icons.schedule,
                                color: overdue ? AppColors.error : AppColors.warning,
                                container: overdue ? AppColors.errorContainer : AppColors.warningContainer,
                              ),
                            StatusChip(item.typeLabel, color: AppColors.textPrimary, container: AppColors.neutralSurface),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(skillLabel(item.skillTag), style: text.titleMedium),
                        Text(
                          l10n.anonymousStudentCase(item.code),
                          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// US28/US29 · Demostraciones finales asignadas; solo aparece si el Verificador tiene alguna
class _DemonstrationsSection extends StatelessWidget {
  final void Function(FinalDemonstration) onOpen;

  const _DemonstrationsSection({required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return BlocBuilder<FinalDemonstrationsBloc, FinalDemonstrationsState>(
      builder: (context, state) {
        return switch (state) {
          FinalDemonstrationsLoading() => const SizedBox.shrink(),
          FinalDemonstrationsError(:final message) => Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(message, style: text.bodySmall?.copyWith(color: AppColors.error)),
          ),
          final FinalDemonstrationsLoaded loaded when loaded.visible.isEmpty => const SizedBox.shrink(),
          final FinalDemonstrationsLoaded loaded => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Semantics(header: true, child: Text(l10n.finalDemonstrations, style: text.titleMedium)),
                  ),
                  Text(
                    l10n.toReviewCount(loaded.pending),
                    style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final d in loaded.visible) _DemonstrationCard(item: d, onTap: () => onOpen(d)),
            ],
          ),
        };
      },
    );
  }
}

class _DemonstrationCard extends StatelessWidget {
  final FinalDemonstration item;
  final VoidCallback onTap;

  const _DemonstrationCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final (label, icon, color, container) = item.awaitsReview
        ? (l10n.videoToReview, Icons.videocam, AppColors.warning, AppColors.warningContainer)
        : item.isApproved
        ? (l10n.approved, Icons.check, AppColors.success, AppColors.successContainer)
        : item.isReviewed
        ? (l10n.rejected, Icons.close, AppColors.error, AppColors.errorContainer)
        : (l10n.waitingVideo, Icons.schedule, AppColors.textSecondary, AppColors.neutralSurface);
    return MergeSemantics(
      child: Semantics(
        button: true,
        onTapHint: l10n.openDemonstrationHint,
        child: Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            StatusChip(label, icon: icon, color: color, container: container),
                            StatusChip(
                              item.modalityLabel,
                              color: AppColors.textPrimary,
                              container: AppColors.neutralSurface,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(skillLabel(item.skillTag), style: text.titleMedium),
                        Text(
                          l10n.scheduledFor(shortDate(item.scheduledAt)),
                          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
