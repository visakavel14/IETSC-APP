import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import 'home_page.dart';
import 'user_home.dart';

class RolePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F1FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: ClipPath(
                  clipper: TriangleClipper(),
                  child: Container(
                    color: Color(0xFF1E2A78),
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              SizedBox(height: 24),
              Center(
                child: Text(
                  'Welcome !!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Text(
                  "Let's tailor your journey — pick your role!",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              SizedBox(height: 40),
              Expanded(
                child: Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      roleButton(Icons.admin_panel_settings, 'ADMIN', context),
                      roleButton(Icons.person, 'USER', context),
                      roleButton(Icons.groups, 'MEMBER', context),
                      roleButton(Icons.block, 'NON MEMBER', context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget roleButton(IconData icon, String role, BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        switch (role) {
          case 'ADMIN':
            Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDashboard()));
            break;
          case 'USER':
            Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
            break;
          case 'MEMBER':
            Navigator.push(context, MaterialPageRoute(builder: (_) => UserHome()));
            break;
          case 'NON MEMBER':
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Access restricted for NON MEMBERS'),
                duration: Duration(seconds: 2),
              ),
            );
            break;
        }
      },
      icon: Icon(icon, color: Colors.black),
      label: Text(
        role,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFB1B8E8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: Size(160, 60),
      ),
    );
  }
}

class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(TriangleClipper oldClipper) => false;
}
