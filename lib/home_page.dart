import 'package:flutter/material.dart';
import 'user_connect_alumni.dart';
import 'user_events.dart';
import 'my_projects.dart';
import 'problem_statement.dart';
import 'achievements.dart';
import 'profile.dart';
import 'sign_up.dart';
import 'user_achievements_page.dart';
class HomePage extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: Container(
          color: Color(0xFF1E2A78),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Color(0xFF1E2A78)),
                child: Text("USER", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
              drawerItem(Icons.home, 'Home', context, () => Navigator.pop(context)),
              drawerItem(Icons.work, 'My Projects', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => MyProjectsScreen()));
              }),
              drawerItem(Icons.event, 'Event Alert', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => EventsScreen()));
              }),
              drawerItem(Icons.folder, 'Problem Statement', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProblemStatementScreen()));
              }),
              drawerItem(Icons.star, 'Achievements', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => UserAchievementsPage1()));
              }),
              drawerItem(Icons.people, 'Connect Alumni', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ConnectAlumniScreen()));
              }),
              drawerItem(Icons.person, 'My Profile', context, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
              }),
              drawerItem(Icons.arrow_back, '← BACK', context, () {
                Navigator.pop(context);
              }),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E2A78),
        title: const Text('IUCEE EWB TCE Student Chapter', style: TextStyle(fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState!.openDrawer(),
        ),
      ),
      backgroundColor: const Color(0xFFFFF0F5), // Light pink background
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                'assets/world_environment_day.png',
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return const Text("Image failed to load", style: TextStyle(color: Colors.red));
                },
              ),
            ),
            const SizedBox(height: 24),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2A78),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Notice Board',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2A78),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'TCE is one of the consortium institutions of IUCEE. The Indo Universal Collaboration for Engineering Education (IUCEE) was conceptualized by over 1500 leaders of engineering education and businesses from US and India in 2007...',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget drawerItem(IconData icon, String title, BuildContext context, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: onTap,
    );
  }
}
