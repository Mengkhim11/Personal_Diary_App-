import 'mood.dart';

class DiaryEntry {
  final String entryId;
  final String title;
  final String content;
  final DateTime date;
  final Mood mood;

  const DiaryEntry({
    required this.entryId,
    required this.title,
    required this.content,
    required this.date,
    required this.mood,
  });

}
