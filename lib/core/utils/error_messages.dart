import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../network/llm_exception.dart';

String describeError(Object error, AppLocalizations l10n) {
  if (error is LlmException) return error.message;
  if (error is SocketException ||
      error is TimeoutException ||
      error is ClientException) {
    return l10n.errorConnection;
  }
  if (error is AuthException) return error.message;
  if (error is PostgrestException || error is StorageException) {
    return l10n.errorServer;
  }
  return l10n.errorGeneric;
}
