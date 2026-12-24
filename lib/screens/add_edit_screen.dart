import 'package:flutter/material.dart';
import '../model/diary_entry.dart';
import '../model/mood.dart';

class AddEditScreen extends StatefulWidget {
  final DiaryEntry? existingEntry;

  const AddEditScreen({super.key, this.existingEntry});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  Mood selectedMood = Mood.happy;

  @override
  void initState() {
    super.initState();

    if (widget.existingEntry != null) {
      titleController.text = widget.existingEntry!.title;
      contentController.text = widget.existingEntry!.content;
      selectedDate = widget.existingEntry!.date;
      selectedMood = widget.existingEntry!.mood;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  String? validateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter a diary title';
    }
    return null;
  }

  String? validateContent(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your diary content';
    }
    return null;
  }

  void pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  void saveEntry() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    String id = DateTime.now().millisecondsSinceEpoch.toString();
    if (widget.existingEntry != null) {
      id = widget.existingEntry!.entryId;
    }

    DiaryEntry entry = DiaryEntry(
      entryId: id,
      title: titleController.text.trim(),
      content: contentController.text.trim(),
      date: selectedDate,
      mood: selectedMood,
    );

    Navigator.pop(context, entry);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingEntry == null ? 'New Entry' : 'Edit Entry'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: titleController,
                validator: validateTitle,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              OutlinedButton(
                onPressed: pickDate,
                child: Text(
                  'Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                ),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: contentController,
                validator: validateContent,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              const Text('Choose mood'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  for (Mood mood in Mood.predefinedMoods)
                    ChoiceChip(
                      label: Text(mood.moodName),
                      selected: mood.moodId == selectedMood.moodId,
                      onSelected: (value) {
                        setState(() {
                          selectedMood = mood;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: saveEntry,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}