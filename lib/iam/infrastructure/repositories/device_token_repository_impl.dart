import 'package:dio/dio.dart';

import '../../../shared/infrastructure/network/session_token.dart';
import '../../domain/repositories/device_token_repository.dart';

class DeviceTokenRepositoryImpl implements DeviceTokenRepository {
  static const _path = '/api/v1/users/me/device-token';

  final Dio dio;
  final SessionToken token;

  DeviceTokenRepositoryImpl({required this.dio, required this.token});

  @override
  Future<void> register(String token) async {
    await dio.put(_path, data: {'token': token});
  }

  // The JWT is read before the first await: the sign-out clears it without waiting for this request,
  // so the header is set here and the auth interceptor keeps it.
  @override
  Future<void> remove() async {
    final jwt = token.value;
    if (jwt == null) return;
    await dio.delete(_path, options: Options(headers: {'Authorization': 'Bearer $jwt'}));
  }
}
