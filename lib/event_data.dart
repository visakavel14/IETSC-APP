class Event {
  final String title;
  final String description;
  final String venue;
  final String time;
  final String date; // or DateTime if parsed
  final String link;

  Event({
    required this.title,
    required this.description,
    required this.venue,
    required this.time,
    required this.date,
    required this.link,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      venue: json['venue'] ?? '',
      time: json['time'] ?? '',
      date: json['date'] ?? '',
      link: json['link'] ?? '',
    );
  }
}
