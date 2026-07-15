import 'package:flutter/material.dart';

class UserProfilePage extends StatelessWidget {
  final nameCtrl = TextEditingController();
  final regCtrl = TextEditingController();
  final rollCtrl = TextEditingController();
  final deptCtrl = TextEditingController();
  final yearCtrl = TextEditingController();
  final roleCtrl = TextEditingController();

  void saveProfile(BuildContext ctx) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text('Profile saved')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile'), backgroundColor: Color(0xFF1E2A78)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: 'Student Name')),
            TextField(controller: regCtrl, decoration: InputDecoration(labelText: 'Reg No')),
            TextField(controller: rollCtrl, decoration: InputDecoration(labelText: 'Roll No')),
            TextField(controller: deptCtrl, decoration: InputDecoration(labelText: 'Department')),
            TextField(controller: yearCtrl, decoration: InputDecoration(labelText: 'Year')),
            TextField(controller: roleCtrl, decoration: InputDecoration(labelText: 'Role')),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1E2A78)),
              onPressed: () => saveProfile(context),
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
