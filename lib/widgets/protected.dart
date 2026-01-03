import 'package:flutter/material.dart';
import '../utils/token_storage.dart';

class Protected extends StatefulWidget {
  final Widget child;
  const Protected({super.key, required this.child});
  @override
  State<Protected> createState() => _ProtectedState();
}

class _ProtectedState extends State<Protected> {
  bool _authorized = false;
  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final (token, expires) = await TokenStorage.loadToken();
    final ok = token != null && token.isNotEmpty && (expires == null || DateTime.now().isBefore(expires));
    if (mounted) {
      setState(() {
        _authorized = ok;
      });
      if (!ok) {
        Navigator.of(context).pushReplacementNamed('/');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _authorized ? widget.child : const SizedBox.shrink();
  }
}

