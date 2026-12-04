import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../assessment/application/bloc/case_review_bloc.dart';
import '../../../assessment/presentation/views/case_review_view.dart';
import '../../../moderation/application/bloc/dispute_detail_bloc.dart';
import '../../../moderation/presentation/views/dispute_detail_view.dart';
import '../../../service_locator.dart';
import '../../domain/models/push_target.dart';

// Opens the screen of a tapped notification on top of the current one, the same way the lists open them.
void openPushTarget(NavigatorState navigator, PushTarget target) {
  final Widget screen = switch (target) {
    VerificationCaseTarget(:final caseId) => BlocProvider(
        create: (_) => getIt<CaseReviewBloc>()..add(CaseReviewRequested(caseId)),
        child: const CaseReviewView(),
      ),
    DisputeTarget(:final disputeId) || CertificateReviewTarget(:final disputeId) => BlocProvider(
        create: (_) => getIt<DisputeDetailBloc>()..add(DisputeEvidenceRequested(disputeId)),
        child: const DisputeDetailView(),
      ),
  };
  navigator.push(MaterialPageRoute<bool>(builder: (_) => screen));
}
