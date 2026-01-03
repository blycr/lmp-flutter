class DeviceCodeResp {
  final String? code;
  final bool disabled;
  final int expiresIn;
  const DeviceCodeResp({this.code, required this.disabled, required this.expiresIn});
  factory DeviceCodeResp.fromJson(Map<String, dynamic> j) {
    return DeviceCodeResp(
      code: j['code'],
      disabled: j['disabled'] == true,
      expiresIn: (j['expires_in'] ?? 0) as int,
    );
  }
}

class VerifyResp {
  final String? token;
  final bool disabled;
  final int expiresIn;
  const VerifyResp({this.token, required this.disabled, required this.expiresIn});
  factory VerifyResp.fromJson(Map<String, dynamic> j) {
    return VerifyResp(
      token: j['token'],
      disabled: j['disabled'] == true,
      expiresIn: (j['expires_in'] ?? 0) as int,
    );
  }
}

