import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAchievementsPage extends StatefulWidget {
  @override
  _AdminAchievementsPageState createState() => _AdminAchievementsPageState();
}

class _AdminAchievementsPageState extends State<AdminAchievementsPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  bool _isSaving = false;

  Future<void> _saveAchievement() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSaving = true;
      });

      try {
        await FirebaseFirestore.instance.collection('achievements').add({
          'title': _titleController.text.trim(),
          'description': _descriptionController.text.trim(),
          'imageUrl': _imageUrlController.text.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Achievement added successfully!')),
        );

        _titleController.clear();
        _descriptionController.clear();
        _imageUrlController.clear();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }

      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin - Add Achievement'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Title',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _titleController,
                validator: (value) =>
                value!.isEmpty ? 'Please enter a title' : null,
              ),
              SizedBox(height: 16),
              Text(
                'Description',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                validator: (value) =>
                value!.isEmpty ? 'Please enter a description' : null,
              ),
              SizedBox(height: 16),
              Text(
                'Image Link',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _imageUrlController,
                validator: (value) =>
                value!.isEmpty ? 'Please enter an image URL' : null,
                onChanged: (value) {
                  setState(() {}); // Update preview in real-time
                },
              ),
              SizedBox(height: 12),
              _imageUrlController.text.isNotEmpty
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  _imageUrlController.text,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Center(
                            child: Text('Invalid Image URL',
                                style: TextStyle(color: Colors.red))),
                      ),
                ),
              )
                  : Container(
                height: 180,
                color: Colors.grey[200],
                child: Center(
                  child: Text('Image preview will appear here'),
                ),
              ),
              SizedBox(height: 20),
              _isSaving
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: _saveAchievement,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent),
                child: Text('Save Achievement'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
