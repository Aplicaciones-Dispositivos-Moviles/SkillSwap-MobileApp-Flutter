import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/domain/utils/formatters.dart';
import '../../../shared/presentation/components/status_chip.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/demonstration_review_bloc.dart';
import '../../domain/models/final_demonstration.dart';

// US28/US29 · El Verificador ve el video de la demostración final y la califica de 0 a 100.
class DemonstrationReviewView extends StatefulWidget {
  const DemonstrationReviewView({super.key});

  @override
  State<DemonstrationReviewView> createState() => _DemonstrationReviewViewState();
}

class _DemonstrationReviewViewState extends State<DemonstrationReviewView> {
  final _score = TextEditingController();
  final _feedback = TextEditingController();

  @override
  void initState() {
    super.initState();
    _score.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _score.dispose();
    _feedback.dispose();
    super.dispose();
  }

  int? get _scoreValue => int.tryParse(_score.text.trim());

  Future<void> _submit() async {
    final l10n = context.l10n;
    final score = _scoreValue;
    final approves = score != null && score >= FinalDemonstration.passingScore;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.demonstrationReviewQuestion(score ?? 0)),
        content: Text(approves ? l10n.demonstrationApproveWarning : l10n.demonstrationRejectWarning),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.demonstrationSubmitReview)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    context.read<DemonstrationReviewBloc>().add(DemonstrationReviewSubmitted(score: score, feedback: _feedback.text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<DemonstrationReviewBloc, DemonstrationReviewState>(
      listener: (context, state) async {
        final video = state.video;
        if (video != null) {
          // Sin una app que abra el enlace, launchUrl devuelve false o lanza una excepción
          final opened = await launchUrl(Uri.parse(video.url), mode: LaunchMode.externalApplication)
              .catchError((Object _) => false);
          if (!opened && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.demonstrationVideoError)));
          }
        }
        if (state.error != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
        }
        if (state.reviewed && context.mounted) {
          final approved = state.demonstration.isApproved;
          await showDialog<void>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              icon: Icon(
                approved ? Icons.check_circle : Icons.cancel,
                color: approved ? AppColors.success : AppColors.error,
                size: 40,
              ),
              title: Text(approved ? l10n.demonstrationApproved : l10n.demonstrationRejected),
              content: Text(l10n.demonstrationReviewRecorded),
              actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.gotIt))],
            ),
          );
          if (context.mounted) Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) => _content(context, state),
    );
  }

  Widget _content(BuildContext context, DemonstrationReviewState state) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final item = state.demonstration;
    final canEdit = item.awaitsReview && !state.submitting && !state.reviewed;
    final score = _scoreValue;
    final validScore = score != null && score >= 0 && score <= 100;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.finalDemonstrationTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Semantics(header: true, child: Text(skillLabel(item.skillTag), style: text.headlineSmall)),
          const SizedBox(height: 4),
          Text(
            [item.modalityLabel, l10n.scheduledFor(shortDate(item.scheduledAt))].join(' · '),
            style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          _VideoCard(item: item, opening: state.openingVideo, enabled: !state.submitting),
          const SizedBox(height: 24),
          if (item.isReviewed)
            _ReviewResult(item)
          else if (item.awaitsReview) ...[
            Semantics(header: true, child: Text(l10n.demonstrationScoreTitle, style: text.titleMedium)),
            const SizedBox(height: 8),
            TextField(
              controller: _score,
              enabled: canEdit,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
              decoration: InputDecoration(
                labelText: l10n.demonstrationScoreLabel,
                helperText: l10n.demonstrationPassingHint(FinalDemonstration.passingScore),
                suffixText: '/ 100',
              ),
            ),
            if (validScore)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    score >= FinalDemonstration.passingScore
                        ? l10n.demonstrationWillApprove
                        : l10n.demonstrationWillReject,
                    style: text.bodySmall?.copyWith(
                      color: score >= FinalDemonstration.passingScore ? AppColors.success : AppColors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.commentForStudent, style: text.titleSmall),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _feedback,
                    enabled: canEdit,
                    minLines: 3,
                    maxLines: 6,
                    maxLength: FinalDemonstration.maxFeedbackLength,
                    decoration: InputDecoration(hintText: l10n.demonstrationFeedbackHint),
                  ),
                ],
              ),
            ),
          ] else
            Text(l10n.demonstrationWaitingVideo, style: text.bodyMedium?.copyWith(color: AppColors.textSecondary)),
        ],
      ),
      bottomNavigationBar: !item.awaitsReview || state.reviewed
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: FilledButton(
                  onPressed: canEdit && validScore ? _submit : null,
                  child: Text(state.submitting ? l10n.sending : l10n.demonstrationSubmitReview),
                ),
              ),
            ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  final FinalDemonstration item;
  final bool opening;
  final bool enabled;

  const _VideoCard({required this.item, required this.opening, required this.enabled});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.videocam_outlined, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Expanded(child: Text(l10n.demonstrationVideoTitle, style: text.titleSmall)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.hasVideo ? l10n.videoSubmittedOn(shortDate(item.videoSubmittedAt)) : l10n.demonstrationNoVideoYet,
              style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            if (item.hasVideo) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: opening
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.play_circle_outline),
                label: Text(l10n.watchVideo),
                onPressed: opening || !enabled
                    ? null
                    : () => context.read<DemonstrationReviewBloc>().add(const DemonstrationVideoRequested()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReviewResult extends StatelessWidget {
  final FinalDemonstration item;

  const _ReviewResult(this.item);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final approved = item.isApproved;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatusChip(
          approved ? l10n.approved : l10n.rejected,
          icon: approved ? Icons.check : Icons.close,
          color: approved ? AppColors.success : AppColors.error,
          container: approved ? AppColors.successContainer : AppColors.errorContainer,
        ),
        const SizedBox(height: 12),
        Text(l10n.demonstrationScoreValue(item.score ?? 0), style: text.titleMedium),
        if ((item.feedback ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(item.feedback!, style: text.bodyMedium),
        ],
      ],
    );
  }
}
