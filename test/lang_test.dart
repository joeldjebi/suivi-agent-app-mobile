import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suivi_agent/core/api_client.dart';
import 'package:suivi_agent/core/session.dart';

/// Capture la dernière requête pour inspecter ses paramètres (dont `lang`).
class _CaptureAdapter implements HttpClientAdapter {
  Uri? lastUri;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastUri = options.uri;
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ApiClient _client(_CaptureAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'http://serveur.test'))
    ..httpClientAdapter = adapter;
  return ApiClient(SessionStore(), dio: dio);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('contenu dynamique : ?lang=en ajouté quand la langue est anglaise', () async {
    final adapter = _CaptureAdapter();
    final api = _client(adapter)..localeCode = () => 'en';

    await api.get<Map<String, dynamic>>('/outlets/visit-forms');
    expect(adapter.lastUri!.queryParameters['lang'], 'en');
  });

  test('français : aucun paramètre lang (le serveur retombe sur le français)', () async {
    final adapter = _CaptureAdapter();
    final api = _client(adapter)..localeCode = () => 'fr';

    await api.get<Map<String, dynamic>>('/outlets/visit-forms');
    expect(adapter.lastUri!.queryParameters.containsKey('lang'), isFalse);
  });

  test('langue inconnue : aucun paramètre lang', () async {
    final adapter = _CaptureAdapter();
    final api = _client(adapter); // localeCode non défini

    await api.get<Map<String, dynamic>>('/zones/available');
    expect(adapter.lastUri!.queryParameters.containsKey('lang'), isFalse);
  });

  test('la langue est préservée avec les autres paramètres', () async {
    final adapter = _CaptureAdapter();
    final api = _client(adapter)..localeCode = () => 'en';

    await api.get<Map<String, dynamic>>('/missions', query: {'status': 'open'});
    expect(adapter.lastUri!.queryParameters['lang'], 'en');
    expect(adapter.lastUri!.queryParameters['status'], 'open');
  });

  test('la clé de cache distingue les langues', () {
    final fr = ApiClient.cacheKey('/outlets/form', null);
    final en = ApiClient.cacheKey('/outlets/form', {'lang': 'en'});
    expect(fr == en, isFalse);
  });
}
