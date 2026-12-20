import 'dart:convert';
import 'dart:async';
import 'app_version.dart';
import 'platform.dart';
import 'package:dio/dio.dart';

import 'config.dart';
import 'session.dart';

/// Erreur renvoyée par l'API, avec son code métier (ZONE_FULL, DAY_STARTED…).
class ApiException implements Exception {
  ApiException(this.message, {this.code, this.status, this.details});

  final String message;
  final String? code;
  final int? status;

  /// Corps de la réponse d'erreur (ex. points de vente semblables d'un doublon).
  final Map<String, dynamic>? details;

  /// Pas de réponse du serveur : réseau absent ou serveur injoignable.
  bool get isNetwork => status == null;

  @override
  String toString() => message;

  factory ApiException.from(Object error) {
    if (error is ApiException) return error;
    if (error is DioException) {
      final response = error.response;
      if (response == null) {
        // Sans réponse (réseau absent ou serveur trop lent) : l'action est gardée et
        // renvoyée plus tard, comme hors ligne.
        final slow =
            error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.sendTimeout;
        return ApiException(
          slow
              ? 'Le serveur met trop de temps à répondre. Réessayez.'
              : 'Vous êtes hors ligne. Réessayez au retour du réseau.',
        );
      }
      final data = response.data;
      final body = data is Map ? data : const {};
      final raw = body['message'];
      final status = response.statusCode ?? 500;
      // Message du serveur seulement s'il accompagne un code métier (déjà en français).
      final message = raw is String && status < 500 && body['code'] is String
          ? raw
          : statusMessage(status);
      return ApiException(
        message,
        code: body['code'] as String?,
        status: response.statusCode,
        details: body.cast<String, dynamic>(),
      );
    }
    return ApiException('Une erreur inattendue est survenue.');
  }
}

/// Message en français selon le statut, quand le serveur n'en donne pas de lisible.
String statusMessage(int status) => switch (status) {
  400 => 'Certaines informations sont manquantes ou invalides.',
  401 => 'Votre session a expiré. Reconnectez-vous.',
  403 => 'Vous n’avez pas accès à cette action.',
  404 => 'Élément introuvable.',
  413 => 'Photo ou envoi trop volumineux.',
  429 => 'Trop de tentatives. Réessayez dans quelques instants.',
  >= 500 => 'Le serveur a rencontré un problème. Réessayez dans un instant.',
  _ => 'La demande n’a pas pu aboutir.',
};

/// Mémoire des réponses (base locale du téléphone).
abstract interface class ResponseCache {
  Future<void> put(String key, String body);
  Future<String?> get(String key);
}

/// Client HTTP : ajoute le jeton, le renouvelle une fois si besoin, sinon déconnecte.
class ApiClient {
  ApiClient(this.session, {Dio? dio, this.onSessionExpired})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: apiUrl,
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 20),
            ),
          ) {
    this.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = session.accessToken;
          if (token != null) options.headers['Authorization'] = 'Bearer $token';
          // Version de l'app : le serveur peut exiger une mise à jour. La version web est
          // toujours la dernière (rechargée depuis le serveur) : jamais bloquée.
          if (AppPlatform.isWeb) {
            // Version web : le serveur sait que le GPS s'arrête quand la page est quittée.
            options.headers['X-App-Client'] = 'web';
          } else {
            options.headers['X-App-Version'] = AppVersion.current;
            options.headers['X-App-Platform'] = AppVersion.platform;
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final request = error.requestOptions;
          // Formule changée ou abonnement suspendu : l'app relit le profil et s'adapte.
          if (error.response?.statusCode == 402) onPlanChanged?.call();
          // App trop ancienne : écran de mise à jour.
          if (error.response?.statusCode == 426) {
            final body = error.response?.data;
            onUpdateRequired?.call(
              body is Map ? body['storeUrl'] as String? : null,
              body is Map ? body['minVersion'] as String? : null,
            );
            return handler.next(error);
          }
          // Connexion, renouvellement, déconnexion : un 401 ne se rattrape pas ; le reste
          // de /auth (profil, photo, mot de passe) renouvelle la session comme ailleurs.
          final isAuthCall = RegExp(
            r'^/auth/(login|refresh|logout|register)',
          ).hasMatch(request.path);
          if (error.response?.statusCode != 401 ||
              isAuthCall ||
              request.extra['retried'] == true) {
            return handler.next(error);
          }
          if (await refresh()) {
            request.extra['retried'] = true;
            request.headers['Authorization'] = 'Bearer ${session.accessToken}';
            try {
              return handler.resolve(await this.dio.fetch(request));
            } on DioException catch (e) {
              return handler.next(e);
            }
          }
          onSessionExpired?.call();
          handler.next(error);
        },
      ),
    );
  }

  final SessionStore session;
  final Dio dio;
  void Function()? onSessionExpired;

  /// Langue de l'utilisateur ('fr' ou 'en'), pour le contenu dynamique traduit côté serveur.
  /// Branché sur la locale de l'app (sélecteur de langue, sinon locale de l'appareil).
  /// Renvoie null tant qu'elle n'est pas connue : le serveur retombe alors sur le français.
  String Function()? localeCode;

  /// Réponse 402 (fonctionnalité hors formule, abonnement suspendu).
  void Function()? onPlanChanged;

  /// Mémoire des écrans : la dernière réponse de chaque lecture, rendue hors ligne.
  ResponseCache? cache;

  /// Joignabilité du serveur (bandeau « Hors ligne », relecture au retour du réseau).
  void Function()? onReachable;
  void Function()? onUnreachable;

  /// Réponse 426 : mise à jour de l'app obligatoire (lien de téléchargement, version).
  void Function(String? storeUrl, String? minVersion)? onUpdateRequired;

  Future<bool>? _refreshing;

  /// Renouvelle le jeton d'accès ; un seul appel à la fois.
  Future<bool> refresh() =>
      _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<bool> _doRefresh() async {
    final token = await session.refreshToken();
    if (token == null) return false;
    try {
      final res = await dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': token},
      );
      await session.save(
        access: res.data!['accessToken'] as String,
        refresh: res.data!['refreshToken'] as String,
      );
      return true;
    } on DioException catch (e) {
      // Hors connexion : on garde la session, elle sera renouvelée plus tard.
      if (e.response == null) return false;
      await session.clear();
      return false;
    }
  }

  /// Lecture : gardée en mémoire ; sans réseau, la dernière version gardée est rendue.
  /// La langue (`?lang=en`) est ajoutée en anglais : le contenu dynamique saisi par la
  /// structure revient traduit (repli français côté serveur). La clé de cache l'inclut,
  /// pour que FR et EN ne partagent pas la même entrée.
  Future<T> get<T>(String path, {Map<String, dynamic>? query}) async {
    final lang = localeCode?.call();
    final q = lang == 'en' ? {...?query, 'lang': 'en'} : query;
    final key = cacheKey(path, q);
    try {
      final data = (await dio.get<T>(path, queryParameters: q)).data;
      onReachable?.call();
      if (data is Map || data is List) {
        unawaited(
          cache?.put(key, jsonEncode(data)).catchError((Object _) {}) ??
              Future<void>.value(),
        );
      }
      return data as T;
    } catch (e) {
      final error = ApiException.from(e);
      if (!error.isNetwork) {
        onReachable?.call();
        throw error;
      }
      onUnreachable?.call();
      final saved = await cache?.get(key).catchError((Object _) => null);
      if (saved != null) return jsonDecode(saved) as T;
      throw error;
    }
  }

  /// Clé de mémoire : adresse et paramètres triés.
  static String cacheKey(String path, Map<String, dynamic>? query) {
    if (query == null || query.isEmpty) return path;
    final keys = query.keys.toList()..sort();
    return '$path?${keys.map((k) => '$k=${query[k]}').join('&')}';
  }

  Future<T> post<T>(String path, [Object? body]) =>
      _wrap(() => dio.post<T>(path, data: body));

  Future<T> patch<T>(String path, [Object? body]) =>
      _wrap(() => dio.patch<T>(path, data: body));

  Future<T> put<T>(String path, [Object? body]) =>
      _wrap(() => dio.put<T>(path, data: body));

  Future<T> delete<T>(String path) => _wrap(() => dio.delete<T>(path));

  Future<T> _wrap<T>(Future<Response<T>> Function() call) async {
    try {
      final data = (await call()).data as T;
      onReachable?.call();
      return data;
    } catch (e) {
      final error = ApiException.from(e);
      error.isNetwork ? onUnreachable?.call() : onReachable?.call();
      throw error;
    }
  }
}
