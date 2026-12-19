import 'dart:convert';
import 'dart:io';

class GeminiService {
  GeminiService._();
  static final instance = GeminiService._();
  String apiKey = '';

  Future<String> sendMessage(String prompt) async {
    if (apiKey.trim().isEmpty) {
      throw Exception('Gemini API anahtarı tanımlı değil.');
    }

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent',
    ).replace(queryParameters: {'key': apiKey.trim()});

    final client = HttpClient();
    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({
        'contents': [
          {
            'role': 'user',
            'parts': [
              {'text': prompt}
            ],
          }
        ],
        'generationConfig': {
          'temperature': 0.7,
          'maxOutputTokens': 1024,
        }
      }));
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        throw Exception('Gemini hatası (${response.statusCode}): $body');
      }
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>? ?? [];
      if (candidates.isEmpty) return 'Gemini yanıt oluşturamadı.';
      final content = candidates.first['content'] as Map<String, dynamic>;
      final parts = content['parts'] as List<dynamic>? ?? [];
      return parts.map((p) => p['text']?.toString() ?? '').join().trim();
    } finally {
      client.close();
    }
  }
}
