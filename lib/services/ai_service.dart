// AIService handles all communication with the Groq AI API.
// Groq is free, fast, and has generous rate limits.
// It sends the user's question + their expense data to the AI
// and returns a helpful, personalized response.

import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  // Private constructor (singleton)
  AIService._privateConstructor();
  static final AIService instance = AIService._privateConstructor();

  // Groq API key — store your key in .env file (never commit .env to git)
  // Replace the empty string below with your key for local development
  final String _apiKey = 'YOUR_GROQ_API_KEY_HERE';

  // Groq API endpoint
  final String _apiUrl = 'https://api.groq.com/openai/v1/chat/completions';

  // Called at app startup — nothing to initialize for Groq
  void initialize() {}

  // Send a message to Groq and get a response
  Future<String> sendMessage(String userMessage, String expenseSummary) async {
    try {
      // Build the prompt with expense context
      final systemPrompt = '''
You are a friendly personal finance assistant inside an Expense Tracker app for Indian users.
You help users understand their spending and give practical money-saving tips.
Keep your answers short, friendly, and easy to understand.
Always use the ₹ (Rupee) symbol for currency amounts.
Always respond in English only.

Here is the user's current expense data:
$expenseSummary
''';

      // Make HTTP POST request to Groq API
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'llama-3.3-70b-versatile', // current active Groq model
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
          'max_tokens': 512,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        // Parse the response
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] ?? 
               'Sorry, I could not generate a response.';
      } else {
        // Show a clean error message
        final error = jsonDecode(response.body);
        final errorMsg = error['error']?['message'] ?? 'Unknown error';
        return 'AI error: $errorMsg\n\nPlease try again.';
      }
    } catch (e) {
      return 'Something went wrong: ${e.toString()}\n\nPlease check your internet connection.';
    }
  }
}
