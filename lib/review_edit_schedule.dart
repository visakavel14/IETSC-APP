import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Event {
  String title;
  String description;
  String venue;
  String time;
  String link;
  DateTime date;

  Event({
    required this.title,
    required this.description,
    required this.venue,
    required this.time,
    required this.link,
    required this.date,
  });
}

class EventListPage extends StatefulWidget {
  const EventListPage({super.key});

  @override
  State<EventListPage> createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  final List<Event> allEvents = [
    Event(
      title: "Event Name",
      description: "Short description",
      venue: "TCE Hall",
      time: "4:00 PM",
      date: DateTime.parse("2025-07-27"),
      link: "https://registration.link",
    ),
  ];

  void _editEvent(Event event) {
    final nameController = TextEditingController(text: event.title);
    final descController = TextEditingController(text: event.description);
    final venueController = TextEditingController(text: event.venue);
    final timeController = TextEditingController(text: event.time);
    final linkController = TextEditingController(text: event.link);

    DateTime selectedDate = event.date;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Event"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameController, decoration: const InputDecoration(labelText: "Title")),
                TextField(controller: descController, decoration: const InputDecoration(labelText: "Description")),
                TextField(controller: venueController, decoration: const InputDecoration(labelText: "Venue")),
                TextField(controller: timeController, decoration: const InputDecoration(labelText: "Time")),
                TextField(controller: linkController, decoration: const InputDecoration(labelText: "Link")),
                const SizedBox(height: 10),
                Text("Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}"),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                    if (picked != null && picked != selectedDate) {
                      setState(() {
                        selectedDate = picked;
                      });
                    }
                  },
                  child: const Text("Select Date"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  event.title = nameController.text;
                  event.description = descController.text;
                  event.venue = venueController.text;
                  event.time = timeController.text;
                  event.link = linkController.text;
                  event.date = selectedDate;
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Event List")),
      body: ListView.builder(
        itemCount: allEvents.length,
        itemBuilder: (context, index) {
          final event = allEvents[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(event.title),
              subtitle: Text(
                "Date: ${DateFormat('yyyy-MM-dd').format(event.date)}\n"
                    "Venue: ${event.venue}\n"
                    "Time: ${event.time}",
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editEvent(event),
              ),
            ),
          );
        },
      ),
    );
  }
}
