import 'package:flutter/material.dart';
import '../model/diary_entry.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<DiaryEntry> entries;
  final ValueChanged<DiaryEntry> onUpdateEntry;
  final ValueChanged<String> onDeleteEntry;

  const SearchScreen({
    super.key,
    required this.entries,
    required this.onUpdateEntry,
    required this.onDeleteEntry,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<DiaryEntry> getResults() {
    String query = searchController.text.toLowerCase().trim();
    List<DiaryEntry> results = [];

    if (query.isEmpty) {
      return results;
    }

    for (DiaryEntry entry in widget.entries) {
      String title = entry.title.toLowerCase();

      String date = '${entry.date.day}/${entry.date.month}/${entry.date.year}';

      String month = entry.date.month.toString().padLeft(2, '0');
      String day = entry.date.day.toString().padLeft(2, '0');
      String isoDate = '${entry.date.year}-$month-$day';

      if (title.contains(query) ||
          date.contains(query) ||
          isoDate.contains(query)) {
        results.add(entry);
      }
    }

    return results;
  }

  void openDetail(DiaryEntry entry) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          entry: entry,
          onUpdateEntry: widget.onUpdateEntry,
          onDeleteEntry: widget.onDeleteEntry,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  void openEntry(DiaryEntry entry) {
    openDetail(entry);
  }

  @override
  Widget build(BuildContext context) {
    List<DiaryEntry> results = getResults();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Diary'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: searchController,
              autofocus: true,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Title or date (e.g. 24/12/2026)',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      searchController.clear();
                    });
                  },
                ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Text(
                      searchController.text.trim().isEmpty
                          ? 'Type a title or date to search.'
                          : 'No matching entries found.',
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      DiaryEntry entry = results[index];

                      return Card(
                        child: ListTile(
                          title: Text(entry.title),
                          subtitle: Text(
                            entry.content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Text(
                            '${entry.date.day}/${entry.date.month}',
                          ),
                          onTap: () {
                            openEntry(entry);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}