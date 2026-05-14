import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/report_screen.dart';
import 'screens/admin_dashboard.dart';
import 'screens/pnp_dashboard.dart';
import 'screens/bfp_dashboard.dart';
import 'screens/heat_index_screen.dart';  // Must match filename exactly
import 'screens/emergency_tips_screen.dart';
import 'screens/evacuation_centers_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://zpwoielplerntoncbwnl.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpwd29pZWxwbGVybnRvbmNid25sIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2NTI1MzQsImV4cCI6MjA5NDIyODUzNH0.UoeR1iXNoa10JJPkKsaHjqV6BUA0Nv_HjRRA-d3oCyE',
  );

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
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/report_screen': (context) => const ReportScreen(),
        '/admin_dashboard': (context) => const AdminDashboard(),
        '/pnp_dashboard': (context) => const PnpDashboard(),
        '/bfp_dashboard': (context) => const BfpDashboard(),
        '/heat_index': (context) => const HeatIndexScreen(), 
        '/emergency_tips': (context) => const EmergencyTipsScreen(),
        '/evacuation_centers': (context) => const EvacuationCentersScreen(),
      },
    );
  }
}