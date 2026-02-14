// ignore: deprecated_member_use
import 'dart:html' as html;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiKeys {
  static String get openAiApiKey {
    final host = html.window.location.host;

    final isLocalhost =
        host.contains('localhost') || host.contains('127.0.0.1');

    if (isLocalhost) {
      final key = dotenv.env['OPENAI_API_KEY'];
      if (key == null || key.isEmpty) {
        throw Exception('OPENAI_API_KEY missing in .env');
      }
      return key;
    }

    const key = String.fromEnvironment('OPENAI_API_KEY');
    if (key.isEmpty) {
      throw Exception(
        'OPENAI_API_KEY missing. '
        'Provide it using --dart-define',
      );
    }
    return key;
  }
}
