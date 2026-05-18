import 'package:flutter/material.dart';
import 'app_router.dart';
import 'core/theme/app_theme.dart';

class DoctorXApp extends StatefulWidget {
  const DoctorXApp({super.key});

  @override
  State<DoctorXApp> createState() => _DoctorXAppState();
}

class _DoctorXAppState extends State<DoctorXApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Doctor X',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      routerConfig: appRouter,
    );
  }
}
