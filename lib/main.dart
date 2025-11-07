import 'package:flutter/material.dart';
import 'routes/routes.dart';

void main() {
  runApp(TConnectApp());
}

class TConnectApp extends StatelessWidget {
  const TConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'T-Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      // Set initial screen
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
