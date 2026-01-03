import 'package:flutter/material.dart';
import '../utils/app_config.dart';
import '../services/auth_service.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('后端地址：${AppConfig.baseUrl}'),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              await AuthService().logout();
              if (!context.mounted) return;
              Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
            },
            icon: const Icon(Icons.logout),
            label: const Text('退出登录'),
          )
        ]),
      ),
    );
  }
}

