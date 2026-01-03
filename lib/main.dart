import 'package:flutter/material.dart';
import 'views/login_view.dart';
import 'views/top_list_view.dart';
import 'views/browse_view.dart';
import 'views/search_view.dart';
import 'views/detail_view.dart';
import 'views/settings_view.dart';
import 'widgets/protected.dart';

void main() {
  runApp(const LmpApp());
}

class LmpApp extends StatelessWidget {
  const LmpApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LMP',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      routes: {
        '/': (c) => const LoginView(),
        '/top': (c) => const Protected(child: TopListView()),
        '/browse': (c) {
          final path = ModalRoute.of(c)!.settings.arguments as String?;
          return Protected(child: BrowseView(initialPath: path));
        },
        '/search': (c) => const Protected(child: SearchView()),
        '/detail': (c) {
          final path = ModalRoute.of(c)!.settings.arguments as String;
          return Protected(child: DetailView(path: path));
        },
        '/settings': (c) => const Protected(child: SettingsView()),
      },
    );
  }
}

