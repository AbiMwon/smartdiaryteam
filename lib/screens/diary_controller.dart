import 'package:intl/intl.dart';
import 'ai_service.dart';

class DiaryController {
  final AIService ai = AIService();

  Map<String, List<String>> diaryEntries = {}; // temporary (later DB)

  Future<Map<String, dynamic>> processEntry(String newEntry) async {
    String today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // Add entry to list for the day
    diaryEntries.putIfAbsent(today, () => []);
    diaryEntries[today]!.add(newEntry);

    // Combine all entries of today
    String combinedText = diaryEntries[today]!.join("\n");

    // Call AI to get summary + emotion
    final analysis = await ai.analyzeDiary(combinedText);

    return analysis;
  }
}