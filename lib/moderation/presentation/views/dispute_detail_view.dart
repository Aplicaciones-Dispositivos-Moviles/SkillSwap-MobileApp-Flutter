import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';
import '../../../shared/presentation/components/justification_dialog.dart';
import '../../../shared/presentation/components/loading_view.dart';
import '../../../shared/presentation/components/message_view.dart';
import '../../../shared/presentation/components/status_chip.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../../shared/presentation/media/media_viewer.dart';
import '../../application/bloc/dispute_detail_bloc.dart';
import '../../domain/models/dispute.dart';
import '../../domain/models/dispute_evidence.dart';

// US35 · Certificado sospechoso: la evidencia del certificado y la decisión del Verificador (verificarlo o rechazarlo).
// S3 · Reporte de un Estudiante: el caso reportado, la decisión y sus notas, el motivo, y la decisión del senior
// (desestimar el reporte o sancionar al Verificador).
class DisputeDetailView extends StatelessWidget {
  const DisputeDetailView({super.key});

  Future<void> _decide(BuildContext context, {required bool verify}) async {
    final bloc = context.read<DisputeDetailBloc>();
    final l10n = context.l10n;
    final notes = await showDialog<String>(
      context: context,
      builder: (_) => JustificationDialog(
        title: verify ? l10n.verifyCertificateQuestion : l10n.rejectCertificateQuestion,
        description: verify ? l10n.verifyCertificateWarning : l10n.rejectCertificateWarning,
        confirmLabel: verify ? l10n.verifyAction : l10n.reject,
        maxLength: Dispute.notesMaxLength,
        destructive: !verify,
      ),
    );
    if (notes != null) bloc.add(DisputeResolutionSubmitted(verify: verify, notes: notes));
  }

  Future<void> _decideReport(BuildContext context, {required bool sanction}) async {
    final bloc = context.read<DisputeDetailBloc>();
    final l10n = context.l10n;
    final notes = await showDialog<String>(
      context: context,
      builder: (_) => JustificationDialog(
        title: sanction ? l10n.sanctionVerifierQuestion : l10n.dismissReportQuestion,
        description: sanction ? l10n.sanctionVerifierWarning : l10n.dismissReportWarning,
        confirmLabel: sanction ? l10n.sanctionVerifier : l10n.dismissReport,
        maxLength: Dispute.notesMaxLength,
        destructive: sanction,
      ),
    );
    if (notes != null) bloc.add(ReportResolutionSubmitted(sanction: sanction, notes: notes));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<DisputeDetailBloc, DisputeDetailState>(
      listener: (context, state) async {
        if (state is DisputeDetailLoaded && state.error != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error!)));
          // 409: la disputa ya no está pendiente; se vuelve a la lista para que se recargue
          if (state.outdated) Navigator.of(context).pop(true);
        }
        if (state is DisputeResolved) {
          final favorable = _favorable(state.resolved);
          await showDialog<void>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              icon: Icon(
                favorable ? Icons.check_circle : Icons.cancel,
                color: favorable ? AppColors.success : AppColors.error,
                size: 40,
              ),
              title: Text(state.resolved.outcomeLabel ?? l10n.disputeResolved),
              content: Text(l10n.disputeDecisionRecorded),
              actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.gotIt))],
            ),
          );
          if (context.mounted) Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        return switch (state) {
          DisputeDetailLoading() => const Scaffold(body: LoadingView()),
          DisputeDetailError(:final message) => Scaffold(
              appBar: AppBar(),
              body: MessageView(icon: Icons.error_outline, title: l10n.disputeOpenError, message: message),
            ),
          DisputeDetailLoaded(:final evidence, :final submitting) => _content(context, evidence, submitting),
          DisputeResolved(:final evidence) => _content(context, evidence, true),
        };
      },
    );
  }

  Widget _content(BuildContext context, DisputeEvidence evidence, bool submitting) {
    if (evidence.dispute.isUserReport) return _reportContent(context, evidence.dispute, submitting);
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final dispute = evidence.dispute;
    final certificate = evidence.certificate;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sourceSuspiciousCertificate)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Text(
            l10n.blindReview,
            style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          _ReasonsCard(dispute),
          const SizedBox(height: 12),
          if (certificate == null)
            _InfoCard(
              title: l10n.certificateSection,
              child: Text(l10n.certificateGone),
            )
          else
            _CertificateCard(certificate),
          if (evidence.matches.isNotEmpty) ...[
            const SizedBox(height: 12),
            _MatchesSection(evidence.matches),
          ],
          const SizedBox(height: 16),
          if (dispute.isPending)
            ..._decision(context, submitting, enabled: certificate != null)
          else
            _ResolvedCard(dispute),
        ],
      ),
    );
  }

  // S3 · El reporte: qué caso, qué se decidió con qué notas y por qué lo reportó el Estudiante
  Widget _reportContent(BuildContext context, Dispute dispute, bool submitting) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sourceUserReport)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Text(
            l10n.reportIntro,
            style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          _ReportedDecisionCard(dispute),
          const SizedBox(height: 12),
          _InfoCard(
            title: l10n.studentReason,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dispute.reason, style: text.bodyMedium),
                const SizedBox(height: 4),
                Text(
                  l10n.openedOn(shortDate(dispute.raisedAt)),
                  style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (dispute.isPending) ..._reportDecision(context, submitting) else _ResolvedCard(dispute),
        ],
      ),
    );
  }

  List<Widget> _reportDecision(BuildContext context, bool submitting) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    if (submitting) return [_sending(context)];
    return [
      Text(l10n.sanctionHint, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: () => _decideReport(context, sanction: false),
        icon: const Icon(Icons.do_not_disturb_on_outlined),
        label: Text(l10n.dismissReport),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        onPressed: () => _decideReport(context, sanction: true),
        style: FilledButton.styleFrom(backgroundColor: AppColors.error),
        icon: const Icon(Icons.gavel_outlined),
        label: Text(l10n.sanctionVerifier),
      ),
    ];
  }

  Widget _sending(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: CircularProgressIndicator(semanticsLabel: context.l10n.sending),
        ),
      );

  List<Widget> _decision(BuildContext context, bool submitting, {required bool enabled}) {
    final l10n = context.l10n;
    if (submitting) return [_sending(context)];
    return [
      FilledButton.icon(
        onPressed: enabled ? () => _decide(context, verify: true) : null,
        icon: const Icon(Icons.verified_outlined),
        label: Text(l10n.verifyCertificate),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(
        onPressed: enabled ? () => _decide(context, verify: false) : null,
        style: FilledButton.styleFrom(backgroundColor: AppColors.error),
        icon: const Icon(Icons.block_outlined),
        label: Text(l10n.rejectCertificate),
      ),
    ];
  }
}

// Una resolución favorable deja el certificado verificado o desestima el reporte
bool _favorable(Dispute dispute) => dispute.outcome == Dispute.upheld || dispute.outcome == Dispute.dismissed;

class _InfoCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _InfoCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Se ve en mayúsculas, pero el lector de pantalla lo lee normal y como encabezado
            Semantics(
              header: true,
              child: Text(
                title.toUpperCase(),
                semanticsLabel: title,
                style: text.labelMedium?.copyWith(color: AppColors.textSecondary),
              ),
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

class _ReasonsCard extends StatelessWidget {
  final Dispute dispute;

  const _ReasonsCard(this.dispute);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return _InfoCard(
      title: l10n.whySuspicious,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final reason in dispute.reasons)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 3, right: 8),
                    child: Icon(Icons.flag_outlined, size: 14, color: AppColors.warning),
                  ),
                  Expanded(child: Text(reason, style: text.bodyMedium)),
                ],
              ),
            ),
          Text(
            l10n.openedOn(shortDate(dispute.raisedAt)),
            style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _CertificateCard extends StatelessWidget {
  final CertificateEvidence certificate;

  const _CertificateCard(this.certificate);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final highRisk = certificate.riskLevel == 'HighRisk';
    final lowRisk = certificate.riskLevel == 'LowRisk';
    final fileUrl = certificate.fileUrl;
    return _InfoCard(
      title: l10n.certificateUnderReview,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(certificate.courseName, style: text.titleSmall)),
              StatusChip(
                certificate.riskLabel,
                color: highRisk ? AppColors.error : (lowRisk ? AppColors.success : AppColors.warning),
                container:
                    highRisk ? AppColors.errorContainer : (lowRisk ? AppColors.successContainer : AppColors.warningContainer),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (certificate.unreadFields.isNotEmpty) ...[
            _UnreadNotice(certificate),
            const SizedBox(height: 12),
          ],
          _Field(l10n.fieldInstitution, certificate.institutionName),
          _Field(l10n.fieldHolderOcr, certificate.holderName),
          Padding(padding: const EdgeInsets.only(bottom: 8), child: _HolderChip(certificate.holderNameComparison)),
          _Field(l10n.fieldIssueDate, certificate.issueDate == null ? '' : certificate.issueDateLabel),
          _Field(l10n.fieldCertificateNumber, certificate.certificateNumber),
          _Field(l10n.fieldVerificationCode, certificate.verificationCode),
          _Field(l10n.fieldRegisteredOn, shortDate(certificate.createdAt)),
          const SizedBox(height: 4),
          if (certificate.verificationUrl.isNotEmpty)
            OutlinedButton.icon(
              onPressed: () => openWebPage(context, certificate.verificationUrl),
              icon: const Icon(Icons.link),
              label: Text(l10n.openOfficialVerification),
            ),
          if (fileUrl != null && fileUrl.isNotEmpty) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => openMedia(context, fileUrl, title: l10n.viewCertificateFile),
              icon: const Icon(Icons.description_outlined),
              label: Text(l10n.viewCertificateFile),
            ),
          ],
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String value;

  const _Field(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // Rótulo y valor se leen juntos: "Institution, Coursera"
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            if (value.isEmpty)
              Text(context.l10n.couldNotRead, style: text.bodyMedium?.copyWith(color: AppColors.warning))
            else
              Text(value, style: text.bodyMedium),
          ],
        ),
      ),
    );
  }
}

// S3 · El caso reportado: su código, la decisión del Verificador y las notas que dejó
class _ReportedDecisionCard extends StatelessWidget {
  final Dispute dispute;

  const _ReportedDecisionCard(this.dispute);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final decision = dispute.reportedDecision;
    final approved = decision == 'Approved';
    final notes = (dispute.reportedNotes ?? '').trim();
    return _InfoCard(
      title: l10n.reportedCase,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dispute.caseCode, style: text.titleSmall),
          if (decision != null) ...[
            const SizedBox(height: 12),
            Text(l10n.reportedDecisionLabel, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 4),
            StatusChip(
              approved ? l10n.approved : l10n.rejected,
              icon: approved ? Icons.check : Icons.close,
              color: approved ? AppColors.success : AppColors.error,
              container: approved ? AppColors.successContainer : AppColors.errorContainer,
            ),
          ],
          const SizedBox(height: 12),
          Text(l10n.reportedNotesLabel, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          if (notes.isEmpty)
            Text(l10n.noReportedNotes, style: text.bodyMedium?.copyWith(color: AppColors.textSecondary))
          else
            Text(notes, style: text.bodyMedium),
        ],
      ),
    );
  }
}

class _ResolvedCard extends StatelessWidget {
  final Dispute dispute;

  const _ResolvedCard(this.dispute);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final favorable = _favorable(dispute);
    final icon = switch (dispute.outcome) {
      Dispute.sanctioned => Icons.gavel_outlined,
      Dispute.dismissed => Icons.do_not_disturb_on_outlined,
      _ => favorable ? Icons.verified_outlined : Icons.block_outlined,
    };
    return _InfoCard(
      title: l10n.yourDecision,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusChip(
            dispute.outcomeLabel ?? l10n.disputeResolved,
            color: favorable ? AppColors.success : AppColors.error,
            container: favorable ? AppColors.successContainer : AppColors.errorContainer,
            icon: icon,
          ),
          const SizedBox(height: 8),
          Text(l10n.resolvedOn(shortDate(dispute.resolvedAt))),
          if ((dispute.resolutionNotes ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(dispute.resolutionNotes!),
          ],
        ],
      ),
    );
  }
}

// Qué datos no pudo leer el OCR; si falta el titular, el revisor tiene que mirar el nombre en el archivo.
class _UnreadNotice extends StatelessWidget {
  final CertificateEvidence certificate;

  const _UnreadNotice(this.certificate);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final message = [
      l10n.ocrUnread(certificate.unreadFields.join(', ')),
      if (certificate.holderUnread) l10n.holderUnreadHint,
    ].join(' ');
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.warningContainer, borderRadius: BorderRadius.circular(8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2, right: 8),
            child: Icon(Icons.visibility_off_outlined, size: 16, color: AppColors.warning),
          ),
          Expanded(
            child: Text(message, style: text.bodySmall?.copyWith(color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}

// Resultado de comparar el titular con el nombre real de la cuenta (la revisión es ciega: no se ve el nombre).
class _HolderChip extends StatelessWidget {
  final String comparison;

  const _HolderChip(this.comparison);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (comparison) {
      CertificateEvidence.holderMatch => StatusChip(
          l10n.holderMatch,
          icon: Icons.check_circle_outline,
        ),
      CertificateEvidence.holderMismatch => StatusChip(
          l10n.holderMismatch,
          color: AppColors.error,
          container: AppColors.errorContainer,
          icon: Icons.warning_amber_outlined,
        ),
      _ => StatusChip(
          l10n.holderNotComparable,
          color: AppColors.warning,
          container: AppColors.warningContainer,
          icon: Icons.help_outline,
        ),
    };
  }
}

// Certificados que otras cuentas ya registraron y que coinciden con el que se revisa, para abrirlos y compararlos.
class _MatchesSection extends StatelessWidget {
  final List<CertificateMatch> matches;

  const _MatchesSection(this.matches);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(l10n.alreadyRegisteredCertificates, style: text.titleMedium)),
        const SizedBox(height: 4),
        Text(
          l10n.matchesIntro,
          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        for (final match in matches) _MatchCard(match),
      ],
    );
  }
}

class _MatchCard extends StatelessWidget {
  final CertificateMatch match;

  const _MatchCard(this.match);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final fileUrl = match.fileUrl;
    final course = (match.courseName ?? '').trim();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(course.isEmpty ? l10n.certificateWithId(match.certificateId) : course, style: text.titleSmall),
                ),
                Text(match.statusLabel, style: text.labelMedium?.copyWith(color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final label in match.matchedByLabels)
                  StatusChip(
                    label,
                    color: AppColors.warning,
                    container: AppColors.warningContainer,
                    icon: Icons.content_copy_outlined,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _Field(l10n.fieldInstitution, match.institutionName ?? ''),
            _Field(l10n.fieldHolderOcr, match.holderName ?? ''),
            _Field(l10n.fieldIssueDate, match.issueDate == null ? '' : shortDay(match.issueDate)),
            _Field(l10n.fieldCertificateNumber, match.certificateNumber ?? ''),
            _Field(l10n.fieldVerificationCode, match.verificationCode ?? ''),
            _Field(l10n.fieldRegisteredOn, shortDate(match.createdAt)),
            const SizedBox(height: 4),
            if (match.hasFile)
              OutlinedButton.icon(
                onPressed: () => openMedia(context, fileUrl!, title: l10n.viewCertificateFile),
                icon: const Icon(Icons.description_outlined),
                label: Text(l10n.viewCertificateFile),
              )
            else
              Text(l10n.fileNotAvailable, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
