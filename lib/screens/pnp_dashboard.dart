import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class PnpDashboard extends StatefulWidget {
  const PnpDashboard({super.key});

  @override
  State<PnpDashboard> createState() => _PnpDashboardState();
}

class _PnpDashboardState extends State<PnpDashboard> {
  /// Logic to clear session and return to Login for the panel demonstration
  void _handleLogout() {
    AuthService().logout();
    // Clears navigation history so the "Back" button is disabled
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    // Accessing the current user to show dynamic data during your presentation
    final currentUser = AuthService().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PNP Command Center'),
        backgroundColor: Colors.blue[900], // Police Blue theme
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Logout Officer',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_police, size: 100, color: Colors.blue),
            const SizedBox(height: 24),
            Text(
              'Welcome, Officer ${currentUser?.lastName ?? "User"}',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              'Active Police Incidents',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Divider(indent: 50, endIndent: 50),
            const SizedBox(height: 16),
            const Text(
              'Monitoring current crime and traffic reports...',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
