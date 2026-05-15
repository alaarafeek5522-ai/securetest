import 'package:flutter/material.dart';
import 'screens/security_screen.dart';
import 'screens/home_screen.dart';
import 'services/update_service.dart';
import 'widgets/update_dialog.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SecureTest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: SecurityScreen(child: const HomeScreen()),
    );
  }
}
