import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ConnectWithAlumniPage extends StatelessWidget {
  const ConnectWithAlumniPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Connect with Alumni"),
        backgroundColor: Colors.indigo,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('alumni').orderBy('graduation_year', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No alumni data available."));
          }

          final alumniList = snapshot.data!.docs;

          return ListView.builder(
            itemCount: alumniList.length,
            itemBuilder: (context, index) {
              final data = alumniList[index].data() as Map<String, dynamic>;
              final name = data['name'] ?? 'Unnamed';
              final batch = data['graduation_year']?.toString() ?? 'Unknown';
              final profession = data['profession'] ?? 'Not specified';
              final contact = data['email'] ?? 'No contact info';

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                elevation: 3,
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Batch: $batch"),
                      Text("Profession: $profession"),
                      Text("Email: $contact"),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.email_outlined),
                    onPressed: () {
                      // Optional: Launch mail or chat screen
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Contacting $name via email...'),
                      ));
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
