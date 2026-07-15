import 'package:flutter/material.dart';

import 'admin_ps.dart';
import 'admin_event.dart';
import 'admin_track_attendance.dart';
import 'invite_alumni.dart';
import 'admin_achievements.dart';
import 'review_edit_schedule.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 180,
            color: const Color(0xFF0D1B8A),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'ADMIN',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _navButton(context, "Home", () {}),
                _navButton(context, "Upload Problem Statement", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const UploadPS()));
                }),
                _navButton(context, "Upload Event", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const UploadEventPage()));
                }),
                _navButton(context, "Track Attendance", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const TrackAttendancePage()));
                }),
                _navButton(context, "Connect Alumni", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ConnectAlumniPage()));
                }),
                _navButton(context, "Update Achievements", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) =>  AdminAchievementsPage()));
                }),
                _navButton(context, "Review/Edit Schedule", () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const EventListPage()));
                }),
                _navButton(context, "< Back", () {
                  Navigator.pop(context);
                }),
              ],
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: const Text(
                "Select an option from the Admin Panel",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navButton(BuildContext context, String label, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        child: Row(
          children: [
            const Icon(Icons.arrow_right, color: Colors.black),
            const SizedBox(width: 5),
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}
