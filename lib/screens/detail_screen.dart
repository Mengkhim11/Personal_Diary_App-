import 'package:flutter/material.dart';
import '../model/diary_entry.dart';
import 'add_edit_screen.dart';

class DetailScreen extends StatelessWidget {
  final DiaryEntry entry;
  final ValueChanged<DiaryEntry> onUpdateEntry;
  final ValueChanged<String> onDeleteEntry;

  const DetailScreen({
    super.key,
    required this.entry,
    required this.onUpdateEntry,
    required this.onDeleteEntry,
  });

  void editEntry(BuildContext context) async {
    DiaryEntry? updatedEntry = await Navigator.push<DiaryEntry>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditScreen(existingEntry: entry),
      ),
    );

    if (updatedEntry != null && context.mounted) {
      onUpdateEntry(updatedEntry);
      Navigator.pop(context);
    }
  }

  void deleteEntry(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Entry?'),
          content: const Text('Are you sure you want to delete this diary entry?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                onDeleteEntry(entry.entryId);
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diary Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              editEntry(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              deleteEntry(context);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Mood: ${entry.mood.moodName}'),
          Text('Date: ${entry.date.day}/${entry.date.month}/${entry.date.year}'),
          const SizedBox(height: 16),
          Text(
            entry.title,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Text(
            entry.content,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}