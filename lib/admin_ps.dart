import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadPS extends StatefulWidget {
  const UploadPS({super.key});

  @override
  State<UploadPS> createState() => _UploadPSState();
}

class _UploadPSState extends State<UploadPS> {
  final TextEditingController _descriptionController = TextEditingController();
  String? _selectedType;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleUpload() async {
    if (_formKey.currentState!.validate() && _selectedType != null) {
      try {
        await FirebaseFirestore.instance.collection('problem_statements').add({
          'type': _selectedType,
          'description': _descriptionController.text.trim(),
          'timestamp': FieldValue.serverTimestamp(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Problem Statement Uploaded!")),
        );

        _descriptionController.clear();
        setState(() => _selectedType = null);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      }
    } else {
      final String missing = _selectedType == null ? "Please select a type" : "Please fill all fields";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(missing)),
      );
    }
  }

  Widget _typeButton(String label) {
    final bool selected = _selectedType == label;
    return ElevatedButton(
      onPressed: () => setState(() => _selectedType = label),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? const Color(0xFF0D1B8A) : Colors.white,
        foregroundColor: selected ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: Colors.black),
        ),
      ),
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1FF),
      appBar: AppBar(
        title: const Text("Upload Problem Statement", style: TextStyle(color: Colors.grey)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text("Problem Statement", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              const Text("TYPE", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  _typeButton("Software"),
                  _typeButton("Hardware"),
                  _typeButton("Hardware cum Software"),
                ],
              ),
              const SizedBox(height: 30),
              TextFormField(
                controller: _descriptionController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Type the problem statement...",
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                validator: (value) =>
                value == null || value.trim().isEmpty ? "Please enter the description" : null,
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _actionButton("Back", () => Navigator.pop(context)),
                  _actionButton("Upload", _handleUpload),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0D1B8A),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20),
      ),
      child: Text(label),
    );
  }
}
