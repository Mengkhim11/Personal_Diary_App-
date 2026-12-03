import 'package:flutter_test/flutter_test.dart';
import 'package:personal_diary_app/model/diary.dart';
import 'package:personal_diary_app/model/diary_entry.dart';
import 'package:personal_diary_app/model/mood.dart';
import 'package:personal_diary_app/service/diary_service.dart';

void main() {
  DiaryEntry createEntry({
    String id = 'E001',
    String title = 'My First Day',
    String content = 'Today was wonderful.',
    DateTime? date,
  }) {
    return DiaryEntry(
      entryId: id,
      title: title,
      content: content,
      date: date ?? DateTime(2026, 1, 1),
      mood: Mood.happy,
    );
  }

  test('Add a valid diary entry', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry());

    expect(diary.totalEntries, 1);
  });

  test('Reject an entry with an empty title', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    expect(
      () => service.addEntry(createEntry(title: '')),
      throwsA(isA<Exception>()),
    );

    expect(diary.totalEntries, 0);
  });

  test('Allow spaces in a title and content', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry(title: '   ', content: '   '));

    expect(diary.totalEntries, 1);
  });

  test('Reject duplicate entry IDs', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry());

    expect(
      () => service.addEntry(createEntry()),
      throwsA(isA<Exception>()),
    );

    expect(diary.totalEntries, 1);
  });

  test('Update an existing diary entry', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry());

    final updatedEntry = createEntry(
      title: 'Updated Title',
      content: 'Updated content.',
    );
    service.updateEntry(updatedEntry);

    expect(diary.entries.first.title, 'Updated Title');
    expect(diary.entries.first.content, 'Updated content.');
  });

  test('Delete an existing diary entry', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry());

    service.deleteEntry('E001');

    expect(diary.totalEntries, 0);
  });

  test('Search entries by keyword', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry(
      id: 'E001',
      title: 'My Holiday',
      content: 'I visited the beach.',
    ));
    service.addEntry(createEntry(
      id: 'E002',
      title: 'My School Day',
      content: 'I studied Flutter.',
    ));

    final results = service.searchEntries('beach');

    expect(results.length, 1);
    expect(results.first.entryId, 'E001');
  });

  test('Find entries by date', () {
    final diary = Diary(diaryId: 'D001', name: 'My Diary');
    final service = DiaryService(diary);

    service.addEntry(createEntry(
      id: 'E001',
      date: DateTime(2026, 1, 1),
    ));
    service.addEntry(createEntry(
      id: 'E002',
      date: DateTime(2026, 1, 2),
    ));

    final results = service.getEntriesByDate(DateTime(2026, 1, 1));

    expect(results.length, 1);
    expect(results.first.entryId, 'E001');
  });
}
