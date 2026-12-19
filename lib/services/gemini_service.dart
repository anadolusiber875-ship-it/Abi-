import 'dart:convert';
import 'dart:io';
import 'dart:async';

class GeminiService {
  GeminiService._();
  static final instance = GeminiService._();
  String apiKey = '';
  static const modelCandidates = [
    'gemini-3-flash-preview',
    'gemini-2.5-flash',
    'gemini-2.0-flash',
  ];

  Future<String> sendMessage(String prompt, {String agentRole = ''}) async {
    if (apiKey.trim().isEmpty) {
      throw Exception('Gemini API anahtarı tanımlı değil.');
    }
    final trimmedPrompt = prompt.trim();
    if (trimmedPrompt.isEmpty) {
      throw Exception('Lütfen bir mesaj yazın.');
    }

    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 15);
    try {
      Object? lastError;
      for (final model in modelCandidates) {
        for (var attempt = 0; attempt < 2; attempt++) {
          try {
            final uri = Uri.parse(
              'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
            ).replace(queryParameters: {'key': apiKey.trim()});
            final request = await client.postUrl(uri).timeout(const Duration(seconds: 20));
            request.headers.contentType = ContentType.json;
            request.headers.removeAll(HttpHeaders.acceptEncodingHeader);
            request.write(jsonEncode({
              'contents': [
                {
                  'role': 'user',
                  'parts': [
                    {'text': agentRole.isEmpty
                        ? trimmedPrompt
                        : 'Sen $agentRole olarak çalışıyorsun. Görevi Türkçe ve kısa cevaplarla tamamla:\n$trimmedPrompt'}
                  ],
                }
              ],
              'generationConfig': {
                'temperature': 0.7,
                'maxOutputTokens': 1024,
              }
            }));
            final response = await request.close().timeout(const Duration(seconds: 25));
            final body = await response.transform(utf8.decoder).join();
            if (response.statusCode == 200) {
              final decoded = jsonDecode(body) as Map<String, dynamic>;
              final candidates = decoded['candidates'] as List<dynamic>? ?? [];
              if (candidates.isEmpty) return 'Gemini bu isteğe yanıt üretmedi.';
              final content = candidates.first['content'] as Map<String, dynamic>;
              final parts = content['parts'] as List<dynamic>? ?? [];
              final text = parts.map((p) => p['text']?.toString() ?? '').join().trim();
              return text.isEmpty ? 'Gemini boş yanıt döndürdü.' : text;
            }
            lastError = _friendlyError(response.statusCode);
          } on TimeoutException {
            lastError = 'Gemini yanıt vermedi; bağlantı zaman aşımına uğradı.';
          } on SocketException {
            lastError = 'İnternet veya Gemini sunucusuna erişilemiyor.';
          }
          if (attempt == 0) await Future<void>.delayed(const Duration(milliseconds: 350));
        }
      }
      throw Exception(lastError ?? 'Gemini yanıt oluşturamadı.');
    } on SocketException {
      throw Exception('İnternet veya Gemini sunucusuna erişilemiyor.');
    } on TimeoutException {
      throw Exception('Gemini yanıt vermedi; bağlantı zaman aşımına uğradı.');
    } finally {
      client.close();
    }
  }

  static String _friendlyError(int statusCode) {
    if (statusCode == 400) return 'Gemini isteği geçersiz buldu. API anahtarını veya promptu kontrol edin.';
    if (statusCode == 403) return 'API anahtarı reddedildi veya Gemini API erişimi kapalı.';
    if (statusCode == 429) return 'Gemini kota sınırına ulaşıldı. Bir süre sonra tekrar deneyin.';
    if (statusCode == 404) return 'Bu model mevcut değil.';
    if (statusCode >= 500) return 'Gemini sunucusunda geçici hata oluştu.';
    return 'Gemini hatası ($statusCode).';
  }
}
