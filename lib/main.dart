import 'package:academia_app/core/helper_functions/on_generate_route.dart';
import 'package:academia_app/feature/splash/presentation/splash_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'core/services/local_storage_service/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager().init();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (BuildContext context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Academia App',
      home: SplashScreen(),
      onGenerateRoute: onGenerateRoutes,
    );
  }
}
