import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/device_provider.dart';
import 'screens/home_screen.dart';
import 'app_theme.dart';

void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DeviceProvider()..loadMockData(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Home',
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
