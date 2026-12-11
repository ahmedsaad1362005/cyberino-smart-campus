class Announcement {
  final String id;
  final String title;
  final String body;
  final int timestamp; // milliseconds since epoch

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
  });

  factory Announcement.fromMap(String id, Map<dynamic, dynamic> map) {
    final ts = map['timestamp'];
    return Announcement(
      id: id,
      title: (map['title'] ?? '').toString(),
      body: (map['body'] ?? '').toString(),
      timestamp: ts is int ? ts : (ts is num ? ts.toInt() : 0),
    );
  }

  String get formattedTime {
    if (timestamp == 0) return 'Just now';
    final d = DateTime.fromMillisecondsSinceEpoch(timestamp);
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final minute = d.minute.toString().padLeft(2, '0');
    final period = d.hour >= 12 ? 'PM' : 'AM';
    return '${months[d.month - 1]} ${d.day}, ${d.year} • $hour12:$minute $period';
  }
}
