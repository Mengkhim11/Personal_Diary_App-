import 'package:flutter_test/flutter_test.dart';
import 'package:personal_diary_app/model/diary.dart';
import 'package:personal_diary_app/model/diary_entry.dart';
import 'package:personal_diary_app/model/mood.dart';
import 'package:personal_diary_app/model/app_settings.dart';

void main() {
  test('Predefined moods should contain four moods', () {
    expect(Mood.predefinedMoods.length, 4);
  });

  test('Diary should add a new entry', () {
    final diary = Diary(
      diaryId: 'D001',
      name: 'My Diary',
    );

    final entry = DiaryEntry(
      entryId: 'E001',
      title: 'My First Day',
      content: 'Today was wonderful.',
      date: DateTime(2026, 1, 1),
      mood: Mood.happy,
    );

    diary.addEntry(entry);

    expect(diary.totalEntries, 1);
  });

  test('DiaryEntry constructor should set provided values', () {
    final entry = DiaryEntry(
      entryId: 'E001',
      title: 'New Title',
      content: 'My content',
      date: DateTime(2026, 1, 1),
      mood: Mood.happy,
    );

    expect(entry.title, 'New Title');
    expect(entry.content, 'My content');
  });

  test('AppSettings should use light theme by default', () {
    const settings = AppSettings();

    expect(settings.theme, AppTheme.light);
    expect(settings.isPinEnabled, false);
  });
}
