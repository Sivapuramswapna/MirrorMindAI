import 'package:google_generative_ai/google_generative_ai.dart';
import '../constants.dart';

class GeminiService {
  final GenerativeModel model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: AppConstants.geminiApiKey,
  );

  Future<String> sendMessage(String message) async {
    try {
      final response = await model.generateContent([
        Content.text(message),
      ]);

      return response.text ?? "No response received.";
    } catch (e) {
      return "Error: $e";
    }
  }
}