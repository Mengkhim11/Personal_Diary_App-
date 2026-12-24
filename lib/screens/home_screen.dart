import 'package:flutter/material.dart';
import '../model/diary_entry.dart';
import 'add_edit_screen.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<DiaryEntry> entries;
  final ValueChanged<DiaryEntry> onAddEntry;
  final ValueChanged<DiaryEntry> onUpdateEntry;
  final ValueChanged<String> onDeleteEntry;

  const HomeScreen({
    super.key,
    required this.entries,
    required this.onAddEntry,
    required this.onUpdateEntry,
    required this.onDeleteEntry,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime month = DateTime(DateTime.now().year, DateTime.now().month);

  DateTime? selectedDate;

  List<String> monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  void changeMonth(int offset) {
    setState(() {
      month = DateTime(month.year, month.month + offset);
    });
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  DiaryEntry? findEntry(DateTime date) {
    for (DiaryEntry entry in widget.entries) {
      if (isSameDay(entry.date, date)) {
        return entry;
      }
    }
    return null;
  }

  void openDetail(DiaryEntry entry) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          entry: entry,
          onUpdateEntry: widget.onUpdateEntry,
          onDeleteEntry: widget.onDeleteEntry,
        ),
      ),
    );
  }

  void openEntry(DiaryEntry entry) {
    openDetail(entry);
  }

  void openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchScreen(
          entries: widget.entries,
          onUpdateEntry: widget.onUpdateEntry,
          onDeleteEntry: widget.onDeleteEntry,
        ),
      ),
    );
  }

  void addEntry() async {
    DiaryEntry? newEntry = await Navigator.push<DiaryEntry>(
      context,
      MaterialPageRoute(builder: (context) => const AddEditScreen()),
    );

    if (newEntry != null) {
      widget.onAddEntry(newEntry);
    }
  }

  Widget buildDay(int day) {
    DateTime date = DateTime(month.year, month.month, day);
    DiaryEntry? entry = findEntry(date);
    bool isSelected = selectedDate != null && isSameDay(date, selectedDate!);

    Color primary = Theme.of(context).colorScheme.primary;
    Color? circleColor;
    Color? textColor;

    if (isSelected) {
      circleColor = primary;
      textColor = Colors.white;
    } else if (entry != null) {
      circleColor = primary.withValues(alpha: 0.2);
      textColor = primary;
    }

    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedDate = null;
          } else {
            selectedDate = date;
          }
        });
        if (entry != null) {
          openEntry(entry);
        }
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(color: circleColor, shape: BoxShape.circle),
        child: Text('$day', style: TextStyle(color: textColor)),
      ),
    );
  }

  Widget buildCalendar() {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;

    int emptyBoxes = month.weekday % 7;

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (String name in ['S', 'M', 'T', 'W', 'T', 'F', 'S'])
          Center(child: Text(name)),

        for (int i = 0; i < emptyBoxes; i++) const SizedBox(),

        for (int day = 1; day <= daysInMonth; day++) buildDay(day),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Image.asset(
              isDark
                  ? 'assets/images/logo_white.png'
                  : 'assets/images/logo.png',
              width: 56,
              height: 56,
            ),
            const SizedBox(width: 10),
            const Text(
              'Zinkry',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            IconButton(
              onPressed: openSearch,
              icon: const Icon(Icons.search),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        changeMonth(-1);
                      },
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Text(
                      '${monthNames[month.month - 1]} ${month.year}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {
                        changeMonth(1);
                      },
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
                buildCalendar(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        ElevatedButton.icon(
          onPressed: addEntry,
          icon: const Icon(Icons.add),
          label: const Text('Add Diary'),
        ),
      ],
    );
  }
}