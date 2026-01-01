import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenRouterDataSource {
  static const String _apiKey = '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';
  static const String _baseUrl = 'https://openrouter.ai/api/v1/chat/completions';
  static const String _model = 'deepseek/deepseek-chat';

  Future<String> sendMessage(String message, List<Map<String, String>> conversationHistory) async {
    try {
      final List<Map<String, dynamic>> messages = [
        {
          'role': 'system',
          'content': 'You are a helpful fitness and nutrition assistant. Provide clear, concise, and friendly responses about workouts, meal plans, and health tips.',
        },
        ...conversationHistory.map((msg) => {
          'role': msg['isUser'] == 'true' ? 'user' : 'assistant',
          'content': msg['content'],
        }),
        {
          'role': 'user',
          'content': message,
        },
      ];

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'https://your-app-url.com',
          'X-Title': 'Fitness App',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'temperature': 0.7,
          'max_tokens': 1000,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] as String;
      } else {
        throw Exception('Failed to get response: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error sending message: $e');
    }
  }
}

