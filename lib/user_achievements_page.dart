import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class UserAchievementsPage1 extends StatefulWidget {
  const UserAchievementsPage1({Key? key}) : super(key: key);

  @override
  State<UserAchievementsPage1> createState() => _UserAchievementsPage1State();
}

class _UserAchievementsPage1State extends State<UserAchievementsPage1> {
  List<Map<String, dynamic>> achievements = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAchievements();
  }

  Future<void> fetchAchievements() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('achievements')
          .orderBy('createdAt', descending: true) // same field as admin save
          .get();

      List<Map<String, dynamic>> loadedAchievements = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'title': data['title'] ?? 'N/A',
          'description': data['description'] ?? 'N/A',
          'imageUrl': data['imageUrl'] ?? '',
        };
      }).toList();

      setState(() {
        achievements = loadedAchievements;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching achievements: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
        backgroundColor: Colors.deepPurple,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : achievements.isEmpty
          ? const Center(child: Text('No achievements available.'))
          : ListView.builder(
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          final String imageUrl = achievement['imageUrl'] ?? '';

          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text('Description: ${achievement['description']}'),
                  const SizedBox(height: 8),

                  // Preview if image link exists
                  if (imageUrl.isNotEmpty)
                    InkWell(
                      onTap: () => _launchURL(imageUrl),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            imageUrl,
                            style: const TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Image.network(
                            imageUrl,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 50, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
