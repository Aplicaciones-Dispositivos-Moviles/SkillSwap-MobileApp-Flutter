import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/components/status_chip.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../../shared/presentation/media/media_viewer.dart';
import '../../application/bloc/case_review_bloc.dart';
import '../../domain/models/rubric.dart';
import '../../domain/models/verification_case.dart';

// T71 · Mock-up 14 "Detalle del caso" (WF-11): evidencia, intento, rúbrica y decisión del Verificador.
class CaseReviewView extends StatefulWidget {
  const CaseReviewView({super.key});

  @override
  State<CaseReviewView> createState() => _CaseReviewViewState();
}

class _CaseReviewViewState extends State<CaseReviewView> {
  final Map<String, RubricLevel> _levels = {};
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _decide(List<RubricCriterion> criteria, {required bool approve, required bool certificate}) async {
    final l10n = context.l10n;
    // Un certificado (S4) queda verificado o rechazado además de completar el nodo
    final warning = certificate
        ? (approve ? l10n.approveCertificateCaseWarning : l10n.rejectCertificateCaseWarning)
        : (approve ? l10n.approveCaseWarning : l10n.rejectCaseWarning);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(approve ? l10n.approveCaseQuestion : l10n.rejectCaseQuestion),
        content: Text(warning),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(approve ? l10n.approve : l10n.reject)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    context.read<CaseReviewBloc>().add(
          CaseDecisionSubmitted(approve: approve, rubricNotes: buildRubricNotes(criteria, _levels, _comment.text)),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<CaseReviewBloc, CaseReviewState>(
      listener: (context, state) async {
        if (state is CaseReviewLoaded && state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
        }
        if (state is CaseResolved) {
          final approved = state.resolved.decision == 'Approved';
          await showDialog<void>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              icon: Icon(
                approved ? Icons.check_circle : Icons.cancel,
                color: approved ? AppColors.success : AppColors.error,
                size: 40,
              ),
              title: Text(approved ? l10n.caseApproved : l10n.caseRejected),
              content: Text(l10n.caseDecisionRecorded),
              actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.gotIt))],
            ),
          );
          if (context.mounted) Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        return switch (state) {
          CaseReviewLoading() => const Scaffold(body: LoadingView()),
          CaseReviewError(:final message) => Scaffold(
              appBar: AppBar(),
              body: MessageView(icon: Icons.error_outline, title: l10n.caseOpenError, message: message),
            ),
          CaseReviewLoaded(:final detail, :final submitting) => _content(context, detail, submitting: submitting),
          CaseResolved(:final detail) => _content(context, detail, submitting: true),
        };
      },
    );
  }

  Widget _content(BuildContext context, CaseDetail detail, {required bool submitting}) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final item = detail.verificationCase;
    final criteria = rubricFor(miniProject: item.isMiniProject, certificate: item.isCertificate);
    final rated = criteria.where((c) => _levels[c.name] != null).length;
    final canDecide = !item.isResolved && !submitting && rated == criteria.length;
    final due = item.isResolved ? null : dueLabel(item.reviewDueAt);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.caseTitle(item.code)),
        actions: [
          if (due != null)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: StatusChip(due, icon: Icons.schedule, color: AppColors.error, container: AppColors.errorContainer),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Semantics(header: true, child: Text(skillLabel(item.skillTag), style: text.headlineSmall)),
          const SizedBox(height: 4),
          Text(
            [item.typeLabel, skillLabel(item.skillTag), if (item.isAppeal) l10n.appealedByStudent].join(' · '),
            style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          _EvidenceCard(item: item, attempt: detail.attempt),
          if (detail.failedQuestions.isNotEmpty) ...[
            const SizedBox(height: 24),
            Semantics(header: true, child: Text(l10n.failedQuestions, style: text.titleMedium)),
            const SizedBox(height: 8),
            for (final q in detail.failedQuestions) _FailedQuestionTile(q),
          ],
          const SizedBox(height: 24),
          if (item.isResolved)
            _ResolvedNotes(item)
          else ...[
            Row(
              children: [
                Expanded(child: Semantics(header: true, child: Text(l10n.evaluationRubric, style: text.titleMedium))),
                Text(
                  l10n.ratedCount(rated, criteria.length),
                  style: text.bodySmall?.copyWith(
                    color: rated == criteria.length ? AppColors.success : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final c in criteria)
              _CriterionCard(
                criterion: c,
                level: _levels[c.name],
                enabled: !submitting,
                onChanged: (level) => setState(() => _levels[c.name] = level),
              ),
            const SizedBox(height: 8),
            // El rótulo y el campo del comentario se leen juntos
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.commentForStudent, style: text.titleSmall),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _comment,
                    enabled: !submitting,
                    minLines: 3,
                    maxLines: 6,
                    maxLength: 600,
                    decoration: InputDecoration(hintText: l10n.commentHint),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: item.isResolved
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (rated == criteria.length)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            suggestsApproval(_levels) ? l10n.rubricSuggestsApproval : l10n.rubricSuggestsRejection,
                            style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                          ),
                        ),
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.error,
                              side: const BorderSide(color: AppColors.error),
                            ),
                            onPressed: canDecide
                                ? () => _decide(criteria, approve: false, certificate: item.isCertificate)
                                : null,
                            child: Text(l10n.reject),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: canDecide
                                ? () => _decide(criteria, approve: true, certificate: item.isCertificate)
                                : null,
                            child: Text(submitting ? l10n.sending : l10n.approveCase),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

// Evidencia del Estudiante y lo que obtuvo en el intento (la IA no pudo cerrar el caso sola)
class _EvidenceCard extends StatelessWidget {
  final VerificationCase item;
  final CaseAttempt? attempt;

  const _EvidenceCard({required this.item, required this.attempt});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final url = item.evidenceUrl;
    final shownUrl = url?.replaceFirst(RegExp(r'^https?://'), '') ?? '';
    final weak = attempt?.weakSubTopic;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(l10n.studentEvidence, style: text.labelMedium?.copyWith(color: AppColors.textSecondary)),
            ),
            const SizedBox(height: 8),
            if (item.isCertificate) ...[
              // S4 · La evidencia es el archivo del certificado, que se abre con los visores de la app
              Text(l10n.certificateCaseHint, style: text.bodyMedium),
              const SizedBox(height: 8),
              if (url == null || url.isEmpty)
                Text(l10n.fileNotAvailable, style: text.bodySmall?.copyWith(color: AppColors.textSecondary))
              else
                OutlinedButton.icon(
                  onPressed: () => openMedia(context, url, title: l10n.certificateFileTitle),
                  icon: const Icon(Icons.description_outlined),
                  label: Text(l10n.viewCertificateFile),
                ),
            ] else if (url == null || url.isEmpty)
              Text(l10n.noEvidenceLink, style: text.bodyMedium)
            else
              // Enlace con área táctil de 48 dp y anunciado como enlace
              Semantics(
                link: true,
                label: l10n.openEvidenceSemantics(shownUrl),
                excludeSemantics: true,
                child: InkWell(
                  onTap: () => openMedia(context, url, title: l10n.studentEvidence),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Row(
                      children: [
                        const Icon(Icons.link, color: AppColors.primary, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            shownUrl,
                            style: text.bodyMedium?.copyWith(color: AppColors.primary),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.open_in_new, size: 18, color: AppColors.textSecondary),
                      ],
                    ),
                  ),
                ),
              ),
            if (attempt != null) ...[
              const Divider(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.auto_awesome, color: AppColors.aiViolet, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      weak == null
                          ? l10n.attemptSummary(attempt!.score, attempt!.totalQuestions)
                          : l10n.attemptSummaryWeak(attempt!.score, attempt!.totalQuestions, weak),
                      style: text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FailedQuestionTile extends StatelessWidget {
  final FailedQuestion question;

  const _FailedQuestionTile(this.question);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${question.position}. ${question.question}', style: text.titleSmall),
              const SizedBox(height: 4),
              Text(
                context.l10n.answeredWith(question.selectedText ?? '—'),
                style: text.bodySmall?.copyWith(color: AppColors.error),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Un criterio con sus cuatro niveles (Insufficient, Basic, Good, Excellent)
class _CriterionCard extends StatelessWidget {
  final RubricCriterion criterion;
  final RubricLevel? level;
  final bool enabled;
  final ValueChanged<RubricLevel> onChanged;

  const _CriterionCard({required this.criterion, required this.level, required this.enabled, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(criterion.name, style: text.titleSmall),
            Text(criterion.description, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 10),
            // The four levels in one row of equal boxes, as in mock-up 14
            Row(
              children: [
                for (final (i, l) in RubricLevel.values.indexed)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 6),
                      // El tooltip dice a qué criterio pertenece el nivel: "Functionality: Good"
                      child: ChoiceChip(
                        label: SizedBox(
                          width: double.infinity,
                          child: FittedBox(fit: BoxFit.scaleDown, child: Text(l.label)),
                        ),
                        labelPadding: EdgeInsets.zero,
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        tooltip: '${criterion.name}: ${l.label}',
                        selected: level == l,
                        showCheckmark: false,
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(color: level == l ? Colors.white : AppColors.textPrimary, fontSize: 12),
                        onSelected: enabled ? (_) => onChanged(l) : null,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Caso ya resuelto: se muestran la decisión y las notas
class _ResolvedNotes extends StatelessWidget {
  final VerificationCase item;

  const _ResolvedNotes(this.item);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final approved = item.decision == 'Approved';
    return Card(
      color: approved ? AppColors.successContainer : AppColors.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(approved ? Icons.check_circle : Icons.cancel, color: approved ? AppColors.success : AppColors.error),
                const SizedBox(width: 8),
                Text(approved ? l10n.approved : l10n.rejected, style: text.titleMedium),
                const Spacer(),
                Text(shortDate(item.resolvedAt), style: text.bodySmall),
              ],
            ),
            if (item.rubricNotes != null) ...[
              const SizedBox(height: 12),
              Text(item.rubricNotes!, style: text.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
