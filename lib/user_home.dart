import 'package:flutter/material.dart';
import 'user_achievements_page.dart';
import 'user_events_page.dart';
import 'user_problem_statements_page.dart';
import 'user_projects_page.dart';
import 'unsure.dart';
import 'user_profile_page.dart';
import 'user_achievements_page.dart';
class UserHome extends StatelessWidget {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  void navigate(BuildContext ctx, Widget screen) {
    Navigator.push(ctx, MaterialPageRoute(builder: (_) => screen));
  }

  Widget drawerItem(BuildContext ctx, IconData icon, String title, Widget screen) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white)),
      onTap: () {
        Navigator.pop(ctx);
        navigate(ctx, screen);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF1E2A78),
        title: Text('College Events'),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState!.openDrawer(),
        ),
      ),
      drawer: Drawer(
        child: Container(
          color: Color(0xFF1E2A78),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Color(0xFF1E2A78)),
                child: Text('USER DASHBOARD', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
              drawerItem(context, Icons.person, 'Profile', UserProfilePage()),
              drawerItem(context, Icons.event, 'Events', UserEventsPage()),
              drawerItem(context, Icons.star, 'Achievements', UserAchievementsPage1()),
              drawerItem(context, Icons.folder, 'Problem Statements', UserProblemStatementsPage()),
              drawerItem(context, Icons.work, 'My Projects', UserProjectsPage()),
              drawerItem(context, Icons.people, 'Connect Alumni', ConnectWithAlumniPage()),
            ],
          ),
        ),
      ),
      body: Center(
        child: Image.asset('assets/your_canvas_image.png'),
      ),
    );
  }
}
