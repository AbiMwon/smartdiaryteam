import 'package:flutter/material.dart';
import 'diary_controller.dart';

class DiaryScreen extends StatefulWidget {
  @override
  _DiaryScreenState createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  final TextEditingController diaryController = TextEditingController();
  final DiaryController diaryControllerLogic = DiaryController();

  bool isSaving = false;

  Future<void> handleSave() async {
    String text = diaryController.text.trim();

    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Write something first!")),
      );
      return;
    }

    setState(() => isSaving = true);

    // Call logic layer (AI + storing)
    final result = await diaryControllerLogic.processEntry(text);

    setState(() => isSaving = false);

    // Clear input
    diaryController.clear();

    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Saved & processed!")),
    );

    // Navigate to summary screen later if needed
    print("Summary: ${result['summary']}");
    print("Emotion: ${result['emotion']}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Diary")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: diaryController,
              maxLines: 10,
              decoration: InputDecoration(
                hintText: "Write your thoughts...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: isSaving ? null : handleSave,
              child: isSaving
                  ? CircularProgressIndicator()
                  : Text("Save Entry"),
            ),
          ],
        ),
      ),
    );
  }
}