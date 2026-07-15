import 'package:flutter/material.dart';

class ConnectAlumniPage extends StatefulWidget {
  const ConnectAlumniPage({Key? key}) : super(key: key);

  @override
  State<ConnectAlumniPage> createState() => _ConnectAlumniPageState();
}

class _ConnectAlumniPageState extends State<ConnectAlumniPage> {
  bool showInteract = false;
  bool showInvite = false;

  final TextEditingController alumniNameController = TextEditingController();
  final TextEditingController batchYearController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final TextEditingController alumniEmailController = TextEditingController();
  final TextEditingController invitationLinkController = TextEditingController();
  final TextEditingController invitationMessageController = TextEditingController();

  Widget _buildBackButton() {
    return Align(
      alignment: Alignment.topLeft,
      child: IconButton(
        icon: const Icon(Icons.arrow_back, size: 22),
        onPressed: () {
          if (showInteract || showInvite) {
            setState(() {
              showInteract = false;
              showInvite = false;
            });
          } else {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  Widget _buildElevatedButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0D1B8A), // Dark blue
        foregroundColor: Colors.white,             // ✅ Force text to white
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildElevatedButton("Back", () {
          setState(() {
            showInteract = false;
            showInvite = false;
          });
        }),
        _buildElevatedButton("Submit", () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Submitted successfully!")),
          );
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1FF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildBackButton(),
            const SizedBox(height: 5),
            if (!showInteract && !showInvite)
              const Text(
                "CONNECT AND GROW WITH ALUMNI",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            if (showInvite)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Reconnect. Relive. Reignite the bond!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 20),
            if (!showInteract && !showInvite)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildElevatedButton("Interact with Alumni", () {
                    setState(() => showInteract = true);
                  }),
                  _buildElevatedButton("Invite Alumni", () {
                    setState(() => showInvite = true);
                  }),
                ],
              ),
            if (showInteract) ...[
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Interact With Alumni",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: alumniNameController,
                decoration: const InputDecoration(
                  labelText: "Alumni Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: batchYearController,
                decoration: const InputDecoration(
                  labelText: "Batch/Year",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: messageController,
                decoration: const InputDecoration(
                  labelText: "Message",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              _buildActionButtons(),
            ],
            if (showInvite) ...[
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Invite Alumni",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: alumniEmailController,
                decoration: const InputDecoration(
                  labelText: "Alumni Mail ID",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: invitationLinkController,
                decoration: const InputDecoration(
                  labelText: "Attach Invitation",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: invitationMessageController,
                decoration: const InputDecoration(
                  labelText: "Invitation Message",
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              _buildActionButtons(),
            ],
          ],
        ),
      ),
    );
  }
}
