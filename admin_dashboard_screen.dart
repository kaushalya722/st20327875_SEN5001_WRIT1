import 'package:flutter/material.dart';
import 'event_list_screen.dart';
import 'add_event_screen.dart';
import 'admin_registration_list.dart';
import 'admin_feedback_list.dart';
import '../screens/login_screen.dart';
import '../screens/user_profile_page.dart';
import '../services/session_manager.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  Map<String, dynamic>? user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final sessionUser = await SessionManager.getUserSession();
    setState(() {
      user = sessionUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;

    
      int crossAxisCount = 2;
      double cardHeight = 150;
      if (width >= 1200) {
        crossAxisCount = 4;
        cardHeight = 200;
      } else if (width >= 900) {
        crossAxisCount = 3;
        cardHeight = 180;
      }

      final double horizontalPadding = width > 800 ? 32 : 8;

      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          title: const Text(
            "ADMIN DASHBOARD",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 8, 8, 8),
              fontSize: 17,
            ),
          ),
        
          actions: [
            IconButton(
              icon: const Icon(Icons.account_circle, size: 30, color: Color.fromARGB(255, 8, 8, 8)),
              onPressed: () {
                if (user != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProfileScreen(user: user!),
                    ),
                  );
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.logout, color: Color.fromARGB(255, 15, 15, 15)),
              onPressed: () async {
                await SessionManager.clearSession();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
        body: Container(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
            child: GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: width / (crossAxisCount * cardHeight),
              children: [
                dashboardCard(
                  icon: Icons.event,
                  title: "Manage Events",
                  colors: const [Color(0xFF36D1DC), Color(0xFF5B86E5)],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EventListScreen()),
                  ),
                ),
                dashboardCard(
                  icon: Icons.add_circle,
                  title: "Add Event",
                  colors: const [Color(0xFF11998E), Color(0xFF38EF7D)],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddEventScreen()),
                  ),
                ),
                dashboardCard(
                  icon: Icons.people,
                  title: "Registrations",
                  colors: const [Color(0xFFFF9966), Color(0xFFFF5E62)],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminRegistrationList()),
                  ),
                ),
                dashboardCard(
                  icon: Icons.feedback,
                  title: "Feedback",
                  colors: const [Color(0xFF8360C3), Color(0xFF2EBF91)],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminFeedbackList()),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 45, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}