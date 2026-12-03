import 'package:dio/dio.dart';

// Pide al backend sus mensajes (ProblemDetail) en el idioma de la app: en-US o es-419.
class LanguageInterceptor extends Interceptor {
  final String Function() languageTag;

  LanguageInterceptor(this.languageTag);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept-Language'] = languageTag();
    handler.next(options);
  }
}
