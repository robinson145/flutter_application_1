import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/report_screen.dart';
import 'screens/admin_dashboard.dart'; // MDRRMO
import 'screens/pnp_dashboard.dart';
import 'screens/bfp_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oas Emergency Response',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red, useMaterial3: true),
      // Initial screen
      home: const LoginScreen(),

      // Clean routes without extra parameters
      routes: {
        '/login': (context) => const LoginScreen(),
        '/report_screen': (context) => const ReportScreen(),
        '/admin_dashboard': (context) => const AdminDashboard(),
        '/pnp_dashboard': (context) => const PnpDashboard(),
        '/bfp_dashboard': (context) => const BfpDashboard(),
      },
    );
  }
}
