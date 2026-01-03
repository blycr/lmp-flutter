import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/state_widgets.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _nameCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;
  String? _error;
  String? _code;

  Future<void> _getCode() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final resp = await _auth.getDeviceCode(_nameCtrl.text.trim());
      setState(() {
        _code = resp.code;
      });
    } catch (e) {
      setState(() {
        _error = '获取认证码失败';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _verify() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final resp = await _auth.verify(_codeCtrl.text.trim());
      if (resp.token != null && mounted) {
        Navigator.of(context).pushReplacementNamed('/top');
      } else {
        setState(() {
          _error = '验证码无效或已过期';
        });
      }
    } catch (_) {
      setState(() {
        _error = '验证失败';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设备认证登录')),
      body: _loading
          ? const LoadingView(message: '处理中...')
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: '设备名称')),
                  const SizedBox(height: 8),
                  FilledButton(onPressed: _getCode, child: const Text('获取认证码')),
                  if (_code != null) ...[
                    const SizedBox(height: 12),
                    Text('认证码：$_code', style: Theme.of(context).textTheme.titleMedium),
                  ],
                  const Divider(height: 24),
                  TextField(controller: _codeCtrl, decoration: const InputDecoration(labelText: '输入认证码')),
                  const SizedBox(height: 8),
                  FilledButton(onPressed: _verify, child: const Text('验证并登录')),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    ErrorView(message: _error!),
                  ],
                ],
              ),
            ),
    );
  }
}

