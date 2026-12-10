import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/llm_config.dart';
import 'ai_usage_guard.dart';
import 'llm_exception.dart';

class LlmClient {
  LlmClient(this._client, {AiUsageGuard? usageGuard})
    : _usageGuard = usageGuard;

  final http.Client _client;
  final AiUsageGuard? _usageGuard;

  Future<String> complete({
    required String system,
    required String user,
    bool json = false,
  }) async {
    if (!LlmConfig.isConfigured) {
      throw const LlmException(
        'LLM API anahtarı yapılandırılmamış. AI_KEY değerini .env '
        'dosyasına ekle.',
      );
    }
    _usageGuard?.ensureAvailable(AiUsageKind.request);

    final response = await _post(
      jsonEncode({
        'model': LlmConfig.model,
        'max_tokens': LlmConfig.maxOutputTokens,
        if (json) 'response_format': {'type': 'json_object'},
        'messages': [
          {'role': 'system', 'content': system},
          {'role': 'user', 'content': user},
        ],
      }),
    );

    final decoded = _decodeBody(response);
    if (response.statusCode != 200) {
      throw LlmException(_errorMessage(response.statusCode, decoded));
    }

    final content = _messageContent(decoded);
    if (content == null || content.trim().isEmpty) {
      throw const LlmException('Model boş yanıt döndürdü. Tekrar dene.');
    }
    await _usageGuard?.record(AiUsageKind.request);
    return _withoutReasoning(content).trim();
  }

  Future<Map<String, dynamic>> completeJson({
    required String system,
    required String user,
  }) async {
    final content = await complete(system: system, user: user, json: true);
    final start = content.indexOf('{');
    final end = content.lastIndexOf('}');
    if (start != -1 && end > start) {
      try {
        final decoded = jsonDecode(content.substring(start, end + 1));
        if (decoded is Map<String, dynamic>) return decoded;
      } on FormatException {
        throw const LlmException(
          'Model beklenen formatta bir yanıt üretemedi. Tekrar dene.',
        );
      }
    }
    throw const LlmException(
      'Model beklenen formatta bir yanıt üretemedi. Tekrar dene.',
    );
  }

  Future<http.Response> _post(String body) async {
    try {
      return await _client
          .post(
            Uri.parse(LlmConfig.baseUrl),
            headers: {
              'content-type': 'application/json',
              'authorization': 'Bearer ${LlmConfig.apiKey}',
            },
            body: body,
          )
          .timeout(LlmConfig.requestTimeout);
    } on Exception {
      throw const LlmException(
        'Sunucuya ulaşılamadı. Bağlantını kontrol edip tekrar dene.',
      );
    }
  }

  Map<String, dynamic> _decodeBody(http.Response response) {
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is Map<String, dynamic>) return decoded;
    } on FormatException {
      return const {};
    }
    return const {};
  }

  String _errorMessage(int statusCode, Map<String, dynamic> body) {
    final error = body['error'];
    final detail = error is Map<String, dynamic>
        ? error['message'] as String?
        : null;

    return switch (statusCode) {
      401 => 'LLM API anahtarı geçersiz.',
      402 => 'LLM hesabında yeterli kredi yok.',
      429 =>
        'İstek limiti aşıldı. Biraz bekleyip tekrar dene.'
            '${detail == null ? '' : '\n\n$detail'}',
      >= 500 => 'LLM servisi şu an yanıt veremiyor. Tekrar dene.',
      _ => detail ?? 'İşlem tamamlanamadı (hata kodu $statusCode).',
    };
  }

  String? _messageContent(Map<String, dynamic> body) {
    final choices = body['choices'];
    if (choices is! List<dynamic> || choices.isEmpty) return null;
    final first = choices.first;
    if (first is! Map<String, dynamic>) return null;
    final message = first['message'];
    if (message is! Map<String, dynamic>) return null;
    final content = message['content'];
    return content is String ? content : null;
  }

  String _withoutReasoning(String content) {
    return content.replaceAll(RegExp(r'<think>.*?</think>', dotAll: true), '');
  }
}
