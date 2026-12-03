import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/domain/services/storage_service.dart';
import '../../../shared/infrastructure/network/api_exception.dart';
import '../../../shared/infrastructure/network/session_token.dart';
import '../../domain/models/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  static const _sessionKey = 'session_user';

  final Dio dio;
  final StorageService storage;
  final SessionToken token;

  AuthRepositoryImpl({required this.dio, required this.storage, required this.token});

  @override
  Future<AuthUser?> restoreSession() async {
    final raw = await storage.read(_sessionKey);
    if (raw == null) return null;
    try {
      final user = AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      token.value = user.token;
      return user;
    } catch (_) {
      await storage.delete(_sessionKey);
      return null;
    }
  }

  @override
  Future<AuthUser> signIn(String username, String password) async {
    try {
      final response = await dio.post(
        '/api/v1/authentication/sign-in',
        data: {'username': username, 'password': password},
      );
      final signedIn = AuthUser.fromJson(response.data as Map<String, dynamic>);
      token.value = signedIn.token;
      final user = signedIn.withFullName(await _readFullName());
      await storage.write(_sessionKey, jsonEncode(user.toJson()));
      return user;
    } on DioException catch (e) {
      switch (e.response?.statusCode) {
        case 401:
          throw ApiException(L10n.current.wrongCredentials, status: 401);
        case 403:
          throw ApiException(L10n.current.verifyEmailFirst, status: 403);
      }
      throw ApiException.from(e, L10n.current.signInError);
    }
  }

  // El nombre completo solo viene en el perfil propio; si falla, se saluda con el usuario.
  Future<String?> _readFullName() async {
    try {
      final response = await dio.get('/api/v1/users/me');
      final name = (response.data as Map<String, dynamic>)['fullName'] as String?;
      return (name == null || name.trim().isEmpty) ? null : name.trim();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    token.value = null;
    await storage.delete(_sessionKey);
  }
}
