import 'package:flutter/material.dart';

import 'screens/about_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/plans_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HboMaxLabApp());
}

class HboMaxLabApp extends StatelessWidget {
  const HboMaxLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HBO Max Lab',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        DetailScreen.routeName: (_) => const DetailScreen(),
        PlansScreen.routeName: (_) => const PlansScreen(),
        AboutScreen.routeName: (_) => const AboutScreen(),
      },
    );
  }
}
