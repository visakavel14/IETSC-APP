import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'event_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';


class UploadEventPage extends StatefulWidget {
  const UploadEventPage({super.key});

  @override
  State<UploadEventPage> createState() => _UploadEventPageState();
}

class _UploadEventPageState extends State<UploadEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _eventNameController = TextEditingController();
  final _shortDescController = TextEditingController();
  final _venueController = TextEditingController();
  final _timeController = TextEditingController();
  final _linkController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void dispose() {
    _eventNameController.dispose();
    _shortDescController.dispose();
    _venueController.dispose();
    _timeController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  void _handleUpload() async {
    if (_formKey.currentState!.validate() && _selectedDate != null) {
      try {
        await FirebaseFirestore.instance.collection('events').add({
          'title': _eventNameController.text.trim(),
          'description': _shortDescController.text.trim(),
          'venue': _venueController.text.trim(),
          'time': _timeController.text.trim(),
          'date': DateFormat('yyyy-MM-dd').format(_selectedDate!),
          'link': _linkController.text.trim(),
          'timestamp': FieldValue.serverTimestamp(), // optional for sorting
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Event Uploaded to Firestore!")),
        );

        Navigator.pop(context); // Go back
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Upload failed: $e")),
        );
      }
    } else {
      String msg = _selectedDate == null
          ? "Please select a date"
          : "Please fill all fields";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _pickDate() async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Widget _inputField(TextEditingController controller, String hintText,
      {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      ),
      validator: (value) =>
      value == null || value.trim().isEmpty ? "Please enter $hintText" : null,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1FF),
      appBar: AppBar(
        title: const Text("Upload Event", style: TextStyle(color: Colors.grey)),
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
              const Text("Event",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _inputField(_eventNameController, "Type the name..."),
              const SizedBox(height: 20),
              _inputField(_shortDescController, "Short description...", maxLines: 3),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text("DATE",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: _pickDate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D1B8A),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(_selectedDate == null
                        ? "Pick Date"
                        : DateFormat('yyyy-MM-dd').format(_selectedDate!)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _inputField(_venueController, "Venue"),
              const SizedBox(height: 20),
              _inputField(_timeController, "Time"),
              const SizedBox(height: 20),
              _inputField(_linkController, "Registration Link"),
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
}
