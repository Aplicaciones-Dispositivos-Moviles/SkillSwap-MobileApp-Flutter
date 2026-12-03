import 'package:dio/dio.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/dispute.dart';
import '../../domain/models/dispute_evidence.dart';
import '../../domain/repositories/moderation_repository.dart';

class ModerationRepositoryImpl implements ModerationRepository {
  final Dio dio;

  ModerationRepositoryImpl({required this.dio});

  @override
  Future<List<Dispute>> getDisputes({bool resolved = false}) async {
    try {
      final response = await dio.get(
        '/api/v1/disputes',
        queryParameters: {'status': resolved ? 'Resolved' : 'Pending'},
      );
      return [for (final d in (response.data as List)) Dispute.fromJson(d as Map<String, dynamic>)];
    } catch (e) {
      throw ApiException.from(e, L10n.current.disputesLoadError);
    }
  }

  @override
  Future<DisputeEvidence> getEvidence(int disputeId) async {
    try {
      final response = await dio.get('/api/v1/disputes/$disputeId/evidence');
      return DisputeEvidence.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ApiException.from(e, L10n.current.disputeOpenError);
    }
  }

  @override
  Future<Dispute> resolveDispute(int disputeId, {required String outcome, required String resolutionNotes}) async {
    try {
      final response = await dio.patch(
        '/api/v1/disputes/$disputeId/resolve',
        data: {'outcome': outcome, 'resolutionNotes': resolutionNotes},
      );
      return Dispute.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ApiException.from(e, L10n.current.decisionSubmitError);
    }
  }
}
