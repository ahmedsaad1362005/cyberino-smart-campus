import 'package:firebase_database/firebase_database.dart';
import '../models/announcement.dart';

class AnnouncementService {
  AnnouncementService._();
  static final AnnouncementService instance = AnnouncementService._();

  final DatabaseReference _ref =
      FirebaseDatabase.instance.ref('announcements');

  /// Live stream: emits a new list every time an announcement is
  /// added, edited or deleted (from the app OR the Firebase console).
  Stream<List<Announcement>> watchAnnouncements() {
    return _ref.onValue.map((event) {
      final value = event.snapshot.value;
      if (value == null || value is! Map) return <Announcement>[];

      final list = <Announcement>[];
      value.forEach((key, val) {
        if (val is Map) {
          list.add(Announcement.fromMap(key.toString(), val));
        }
      });
      list.sort((a, b) => b.timestamp.compareTo(a.timestamp)); // newest first
      return list;
    });
  }

  Future<void> add(String title, String body) {
    return _ref.push().set({
      'title': title,
      'body': body,
      'timestamp': ServerValue.timestamp,
    });
  }

  Future<void> update(String id, String title, String body) {
    return _ref.child(id).update({'title': title, 'body': body});
  }

  Future<void> delete(String id) => _ref.child(id).remove();
}
