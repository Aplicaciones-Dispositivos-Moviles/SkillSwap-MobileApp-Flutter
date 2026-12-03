import 'package:dio/dio.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../domain/models/shareable_credential.dart';
import '../../domain/models/wallet.dart';
import '../../domain/repositories/recognition_repository.dart';

class RecognitionRepositoryImpl implements RecognitionRepository {
  final Dio dio;

  RecognitionRepositoryImpl({required this.dio});

  @override
  Future<Wallet?> getWallet(int userId) async {
    try {
      final response = await dio.get('/api/v1/wallets/$userId');
      return Wallet.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.from(e, L10n.current.walletLoadError);
    }
  }

  @override
  Future<List<CreditTransaction>> getTransactions(int userId) async {
    try {
      final response = await dio.get('/api/v1/wallets/$userId/transactions');
      return [for (final t in (response.data as List)) CreditTransaction.fromJson(t as Map<String, dynamic>)];
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const [];
      throw ApiException.from(e, L10n.current.transactionsLoadError);
    }
  }

  @override
  Future<List<ShareableCredential>> getShareableCredentials() async {
    try {
      final response = await dio.get('/api/v1/shareable-credentials');
      return [for (final c in (response.data as List)) ShareableCredential.fromJson(c as Map<String, dynamic>)];
    } catch (e) {
      throw ApiException.from(e, L10n.current.credentialsLoadError);
    }
  }

  @override
  Future<ShareableCredential> createShareableCredential(String skillTag) async {
    try {
      final response = await dio.post('/api/v1/shareable-credentials', data: {'skillTag': skillTag});
      return ShareableCredential.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw ApiException(L10n.current.skillNotVerified, status: 409);
      }
      throw ApiException.from(e, L10n.current.publicLinkError);
    }
  }

  @override
  Future<CreditTransaction> redeem(String item, {String? idempotencyKey}) async {
    try {
      final response = await dio.post(
        '/api/v1/credit-transactions/redeem',
        data: {'item': item},
        options: idempotencyKey == null ? null : Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
      return CreditTransaction.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ApiException.from(e, L10n.current.redeemError);
    }
  }
}
