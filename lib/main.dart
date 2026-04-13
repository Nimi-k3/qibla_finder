import 'package:flutter/material.dart';
import 'package:qibla/core/core.dart';

void main() => runApp(const QiblaApp());

class QiblaApp extends StatelessWidget {
  const QiblaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Qibla Finder',
      routerConfig: AppRouter.router,
    );
  }
}