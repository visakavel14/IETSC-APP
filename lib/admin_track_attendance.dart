import 'package:flutter/material.dart';

class TrackAttendancePage extends StatefulWidget {
  const TrackAttendancePage({super.key});

  @override
  State<TrackAttendancePage> createState() => _TrackAttendancePageState();
}

class _TrackAttendancePageState extends State<TrackAttendancePage> {
  String _selectedOption = "";
  final TextEditingController _eventController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();

  void _submitForm() {
    if (_selectedOption == "event" && _eventController.text.trim().isEmpty) {
      _showMessage("Please enter event name");
    } else if (_selectedOption == "name" && _nameController.text.trim().isEmpty) {
      _showMessage("Please enter student name");
    } else if (_selectedOption == "id" && _idController.text.trim().isEmpty) {
      _showMessage("Please enter student ID");
    } else if (_selectedOption.isEmpty) {
      _showMessage("Please select an option");
    } else {
      _showMessage("Attendance Tracked!");
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _optionTile(String value, String label) {
    return RadioListTile<String>(
      title: Text(label),
      value: value,
      groupValue: _selectedOption,
      onChanged: (val) {
        setState(() => _selectedOption = val!);
      },
    );
  }

  Widget _inputField(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 20),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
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
        padding: const EdgeInsets.symmetric(horizontal: 24),
      ),
      child: Text(label),
    );
  }

  @override
  void dispose() {
    _eventController.dispose();
    _nameController.dispose();
    _idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1FF), // ✅ Added your lavender background
      appBar: AppBar(
        title: const Text("Attendance", style: TextStyle(color: Colors.grey)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            _optionTile("event", "Track by Event Name"),
            if (_selectedOption == "event")
              _inputField(_eventController, "Enter Event Name"),

            _optionTile("name", "Track by Student Name"),
            if (_selectedOption == "name")
              _inputField(_nameController, "Enter Student Name"),

            _optionTile("id", "Track by Student ID"),
            if (_selectedOption == "id")
              _inputField(_idController, "Enter Student ID"),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _actionButton("Back", () => Navigator.pop(context)),
                _actionButton("Track", _submitForm),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
