class AIService {
  Future<Map<String, String>> analyzeDiary(String text) async {

    // TODO: replace with real AI API call later
    // ------ Simulated logic ------
    
    String emotion = "Neutral";
    if (text.contains("happy")) emotion = "Happy 😄";
    if (text.contains("sad")) emotion = "Sad 😢";
    if (text.contains("angry")) emotion = "Angry 😡";

    String summary = "Summary AI will go here based on text.";
    
    return {
      "summary": summary,
      "emotion": emotion,
    };
  }
}