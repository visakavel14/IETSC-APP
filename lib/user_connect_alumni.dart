import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ConnectAlumniScreen extends StatelessWidget {
  const ConnectAlumniScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Connect with Alumni")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('alumni').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No alumni yet."));
          }
          final alumni = snapshot.data!.docs;
          return ListView(
            children: alumni.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text(data['name'] ?? 'Alumnus'),
                  subtitle: Text("Field: ${data['field'] ?? ''}\nYear: ${data['year'] ?? ''}"),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}