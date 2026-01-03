import 'package:dio/dio.dart';
import '../utils/app_config.dart';
import '../utils/token_storage.dart';

class ApiClient {
  final Dio dio;
  ApiClient._(this.dio);
  static final ApiClient _instance = ApiClient._(_create());
  factory ApiClient() => _instance;

  static Dio _create() {
    final d = Dio(BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ));
    d.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final (token, _) = await TokenStorage.loadToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (e, handler) {
        handler.next(e);
      },
    ));
    return d;
  }
}

