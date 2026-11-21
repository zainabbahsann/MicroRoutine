
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const MicroRoutineApp());
}

class MicroRoutineApp extends StatelessWidget {
  const MicroRoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'MicroRoutine',

      theme: AppTheme.lightTheme,

      home: const SplashScreen(),
    );
  }
}
