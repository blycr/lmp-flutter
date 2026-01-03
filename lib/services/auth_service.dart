import 'package:dio/dio.dart';
import '../models/auth.dart';
import '../utils/token_storage.dart';
import 'api_client.dart';

class AuthService {
  final Dio _dio = ApiClient().dio;

  Future<DeviceCodeResp> getDeviceCode(String deviceName) async {
    final Response<Map<String, dynamic>> resp =
        await _dio.post<Map<String, dynamic>>('/auth/device/code', data: {'device_name': deviceName});
    return DeviceCodeResp.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<VerifyResp> verify(String code) async {
    final Response<Map<String, dynamic>> resp =
        await _dio.post<Map<String, dynamic>>('/auth/device/verify', data: {'code': code});
    final v = VerifyResp.fromJson(resp.data as Map<String, dynamic>);
    if (v.token != null) {
      final expiresAt = DateTime.now().add(Duration(seconds: v.expiresIn));
      await TokenStorage.saveToken(v.token!, expiresAt);
    }
    return v;
  }

  Future<void> logout() async {
    await TokenStorage.clear();
  }
}

