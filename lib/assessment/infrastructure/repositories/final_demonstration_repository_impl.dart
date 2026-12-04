import 'package:dio/dio.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/final_demonstration.dart';
import '../../domain/repositories/final_demonstration_repository.dart';

class FinalDemonstrationRepositoryImpl implements FinalDemonstrationRepository {
  final Dio dio;

  FinalDemonstrationRepositoryImpl({required this.dio});

  @override
  Future<List<FinalDemonstration>> getAssigned() async {
    try {
      final response = await dio.get('/api/v1/final-demonstrations/assigned');
      return [for (final d in (response.data as List)) FinalDemonstration.fromJson(d as Map<String, dynamic>)];
    } catch (e) {
      throw ApiException.from(e, L10n.current.demonstrationsLoadError);
    }
  }

  @override
  Future<DemonstrationVideo> getVideo(int demonstrationId) async {
    try {
      final response = await dio.get('/api/v1/final-demonstrations/$demonstrationId/video');
      return DemonstrationVideo.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ApiException.from(e, L10n.current.demonstrationVideoError);
    }
  }

  @override
  Future<FinalDemonstration> review(int demonstrationId, {required int score, String? feedback}) async {
    final comment = feedback?.trim();
    try {
      final response = await dio.patch(
        '/api/v1/final-demonstrations/$demonstrationId/review',
        data: {'score': score, if (comment != null && comment.isNotEmpty) 'feedback': comment},
      );
      return FinalDemonstration.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw ApiException(L10n.current.demonstrationAlreadyReviewed, status: 409);
      }
      throw ApiException.from(e, L10n.current.demonstrationReviewError);
    }
  }
}
