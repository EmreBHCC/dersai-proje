import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../network/llm_exception.dart';

const String _connectionMessage =
    'İnternet bağlantını kontrol edip tekrar dene.';
const String _serverMessage =
    'Sunucuya şu an ulaşılamıyor. Biraz sonra tekrar dene.';
const String _genericMessage = 'Bir şeyler ters gitti. Lütfen tekrar dene.';

String describeError(Object error) {
  if (error is LlmException) return error.message;
  if (error is SocketException ||
      error is TimeoutException ||
      error is ClientException) {
    return _connectionMessage;
  }
  if (error is AuthException) return error.message;
  if (error is PostgrestException || error is StorageException) {
    return _serverMessage;
  }
  return _genericMessage;
}
