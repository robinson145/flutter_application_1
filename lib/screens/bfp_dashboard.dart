import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class BfpDashboard extends StatefulWidget {
  const BfpDashboard({super.key});

  @override
  State<BfpDashboard> createState() => _BfpDashboardState();
}

class _BfpDashboardState extends State<BfpDashboard> {
  /// Logic to clear session and return to Login for the panel demonstration
  void _handleLogout() {
    AuthService().logout();
    // Clears navigation history to prevent backing into the dashboard
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    // Accessing the current user for a professional "logged-in" look
    final currentUser = AuthService().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BFP Fire Station'),
        backgroundColor: Colors.red[900], // Fire Red theme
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
            const Icon(Icons.fire_truck, size: 100, color: Colors.red),
            const SizedBox(height: 24),
            Text(
              'Welcome, Officer ${currentUser?.lastName ?? "User"}',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fire & Rescue Dispatch',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Divider(indent: 50, endIndent: 50, thickness: 1),
            const SizedBox(height: 16),
            const Text(
              'Awaiting emergency fire alerts...',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
