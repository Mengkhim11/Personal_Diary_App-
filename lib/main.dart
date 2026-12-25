import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'model/diary_entry.dart';
import 'model/mood.dart';

void main() {
  runApp(const PersonalDiaryApp());
}

class PersonalDiaryApp extends StatefulWidget {
  const PersonalDiaryApp({super.key});

  @override
  State<PersonalDiaryApp> createState() => _PersonalDiaryAppState();
}

class _PersonalDiaryAppState extends State<PersonalDiaryApp> {
  bool isDarkMode = false;

  List<DiaryEntry> entries = [
    DiaryEntry(
      entryId: '1',
      title: 'A Peaceful Morning',
      content:
          'Woke up early, had a warm cup of coffee, and planned my week. Feeling grateful for the quiet morning.',
      date: DateTime.now(),
      mood: Mood.calm,
    ),
    DiaryEntry(
      entryId: '2',
      title: 'I have a crush',
      content:
          'I think i have a crush on someone. She is so cute and funny. I want to confess my feelings to her but im too scared.',
      date: DateTime.now().subtract(const Duration(days: 1)),
      mood: Mood.excited,
    ),
  ];

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  void addEntry(DiaryEntry entry) {
    setState(() {
      entries.insert(0, entry); 
    });
  }

  void updateEntry(DiaryEntry updatedEntry) {
    setState(() {
      for (int i = 0; i < entries.length; i++) {
        if (entries[i].entryId == updatedEntry.entryId) {
          entries[i] = updatedEntry;
        }
      }
    });
  }

  void deleteEntry(String entryId) {
    setState(() {
      entries.removeWhere((entry) => entry.entryId == entryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    Color mainColor = const Color(0xFF5B67CA);

    return MaterialApp(
      title: 'Zinkry',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: mainColor,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: mainColor,
        brightness: Brightness.dark,
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainShell(
        entries: entries,
        onAddEntry: addEntry,
        onUpdateEntry: updateEntry,
        onDeleteEntry: deleteEntry,
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final List<DiaryEntry> entries;
  final ValueChanged<DiaryEntry> onAddEntry;
  final ValueChanged<DiaryEntry> onUpdateEntry;
  final ValueChanged<String> onDeleteEntry;
  final bool isDarkMode;
  final ValueChanged<bool> onToggleTheme;

  const MainShell({
    super.key,
    required this.entries,
    required this.onAddEntry,
    required this.onUpdateEntry,
    required this.onDeleteEntry,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      HomeScreen(
        entries: widget.entries,
        onAddEntry: widget.onAddEntry,
        onUpdateEntry: widget.onUpdateEntry,
        onDeleteEntry: widget.onDeleteEntry,
      ),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    return Scaffold(
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}