import 'package:dio/dio.dart';

import 'api_client.dart';
import 'field_photo.dart';
import 'models.dart';
import 'photo_files.dart';

/// Appels de l'API utilisés par l'app de l'agent.
class Repository {
  Repository(this.api);

  final ApiClient api;

  /// Connexion à l'app mobile : numéro de téléphone et mot de passe.
  Future<Map<String, dynamic>> login(String phone, String password) =>
      api.post<Map<String, dynamic>>('/auth/login', {
        'phone': phone,
        'password': password,
      });

  /// Profil brut (/auth/me) : utilisateur, structure, réglages, formule.
  Future<Map<String, dynamic>> meJson() =>
      api.get<Map<String, dynamic>>('/auth/me');

  /// Agent : son groupe, son ou ses chefs et les zones qu'il peut choisir.
  Future<AgentTeam> myTeam() async =>
      AgentTeam.fromJson(await api.get<Map<String, dynamic>>('/me/team'));

  Future<void> logout(String refreshToken) =>
      api.post<void>('/auth/logout', {'refreshToken': refreshToken});

  // Profil de l'utilisateur connecté : chaque appel renvoie le profil à jour.

  Future<Map<String, dynamic>> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
  }) => api.patch<Map<String, dynamic>>('/auth/me', {
    if (firstName != null) 'firstName': firstName,
    if (lastName != null) 'lastName': lastName,
    if (email != null) 'email': email,
  });

  /// Langue de l'utilisateur ('fr'/'en') : aligne les notifications générées par le
  /// serveur (alertes, missions…) sur la langue de l'application.
  Future<Map<String, dynamic>> setLocale(String locale) =>
      api.patch<Map<String, dynamic>>('/auth/me', {'locale': locale});

  /// Renvoie de nouveaux jetons : les autres appareils sont déconnectés, pas celui-ci.
  Future<Map<String, dynamic>> changePassword(String current, String next) =>
      api.patch<Map<String, dynamic>>('/auth/password', {
        'currentPassword': current,
        'newPassword': next,
      });

  Future<Map<String, dynamic>> uploadAvatar(List<int> bytes) =>
      api.put<Map<String, dynamic>>(
        '/auth/me/avatar',
        FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: 'photo.jpg'),
        }),
      );

  Future<Map<String, dynamic>> deleteAvatar() =>
      api.delete<Map<String, dynamic>>('/auth/me/avatar');

  /// Photo de profil d'un utilisateur (soi, ou un agent pour le chef).
  Future<List<int>?> avatarBytes(String userId) async {
    try {
      return (await api.dio.get<List<int>>(
        '/users/$userId/avatar',
        options: _bytes,
      )).data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.from(e);
    }
  }

  Future<Me> me() async =>
      Me.fromJson(await api.get<Map<String, dynamic>>('/auth/me'));

  Future<Map<String, dynamic>> branding() =>
      api.get<Map<String, dynamic>>('/branding');

  Future<List<int>> logoBytes() async =>
      (await api.dio.get<List<int>>('/branding/logo', options: _bytes)).data!;

  Future<DayState> currentDay() async =>
      DayState.fromJson(await api.get<Map<String, dynamic>>('/days/current'));

  Future<AvailableZones> availableZones() async => AvailableZones.fromJson(
    await api.get<Map<String, dynamic>>('/zones/available'),
  );

  Future<ZoneRequest> requestZone(String zoneId) async => ZoneRequest.fromJson(
    await api.post<Map<String, dynamic>>('/zone-requests', {'zoneId': zoneId}),
  );

  Future<void> cancelRequest(String id) =>
      api.post<Map<String, dynamic>>('/zone-requests/$id/cancel');

  Future<WorkDay> dayAction(String action) async =>
      WorkDay.fromJson(await api.post<Map<String, dynamic>>('/days/$action'));

  Future<Map<String, dynamic>> sendPositions(
    String dayId,
    List<Map<String, dynamic>> points,
  ) => api.post<Map<String, dynamic>>('/positions/batch', {
    'dayId': dayId,
    'points': points,
  });

  /// Missions visibles ; le chef voit aussi celles qu'il a désactivées (pour les réactiver).
  Future<List<Map<String, dynamic>>> missionsJson() async =>
      ((await api.get<Map<String, dynamic>>(
                '/missions',
                query: {'limit': 100, 'includeInactive': true},
              ))['items']
              as List)
          .cast<Map<String, dynamic>>();

  Future<Map<String, dynamic>> missionJson(String id) =>
      api.get<Map<String, dynamic>>('/missions/$id');

  Future<List<Submission>> submissions(
    String missionId, {
    SubmissionFilter filter = const SubmissionFilter(),
  }) async => (await api.get<List<dynamic>>(
    '/missions/$missionId/submissions',
    query: filter.query(DateTime.now()),
  )).map((s) => Submission.fromJson(s as Map<String, dynamic>)).toList();

  /// Photo d'un formulaire : renvoie son identifiant (un renvoi ne crée pas de doublon).
  Future<String> uploadPhoto(FieldPhoto photo, {String? kind}) async =>
      (await api.post<Map<String, dynamic>>(
            '/photos',
            FormData.fromMap({
              'kind': ?kind,
              'file': await photoUpload(photo.path),
              'clientId': photo.clientId,
              'takenAt': photo.takenAt.toUtc().toIso8601String(),
              if (photo.lat != null) 'lat': photo.lat,
              if (photo.lng != null) 'lng': photo.lng,
              if (photo.accuracy != null) 'accuracy': photo.accuracy,
            }),
          ))['id']
          as String;

  /// « Ma semaine » : la semaine du jour [date] (la semaine en cours par défaut).
  Future<WeekSummary> week([String? date]) async => WeekSummary.fromJson(
    await api.get<Map<String, dynamic>>(
      '/me/week',
      query: {if (date != null) 'date': date},
    ),
  );

  Future<void> submit(String missionId, Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/missions/$missionId/submissions', body);

  // Points de vente (formule qui les inclut).

  /// Champs de la fiche et types de commerce proposés.
  Future<Map<String, dynamic>> outletForm() =>
      api.get<Map<String, dynamic>>('/outlets/form');

  /// Points de vente visibles ; autour d'une position, du plus proche au plus loin.
  Future<Map<String, dynamic>> outlets({
    String? q,
    String? status,
    double? lat,
    double? lng,
    double? radius,
    bool unlocated = false,
    bool overdue = false,
    int limit = 100,
  }) => api.get<Map<String, dynamic>>(
    '/outlets',
    query: {
      if (overdue) 'overdue': true,
      if (q != null && q.isNotEmpty) 'q': q,
      'status': ?status,
      'lat': ?lat,
      'lng': ?lng,
      'radius': ?radius,
      if (unlocated) 'unlocated': true,
      'limit': limit,
    },
  );

  /// Analyse d'une photo de rayon par l'IA ; null si la photo n'est pas analysée. Jamais
  /// lue depuis la mémoire : l'état change pendant l'attente.
  Future<ShelfAnalysis?> shelfAnalysis(String photoId) async {
    try {
      final data = (await api.dio.get<Map<String, dynamic>>(
        '/photo-ai/photos/$photoId',
      )).data!;
      return ShelfAnalysis.fromJson(data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.from(e);
    }
  }

  /// Photo envoyée (fiche d'un point de vente, formulaire) ; null si introuvable.
  Future<List<int>?> photoBytes(String id) async {
    try {
      return (await api.dio.get<List<int>>(
        '/photos/$id',
        options: _bytes,
      )).data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.from(e);
    }
  }

  /// Mission de visites : ses points de vente, à visiter d'abord, les plus proches en tête.
  Future<List<dynamic>> missionOutlets(String id, {double? lat, double? lng}) =>
      api.get<List<dynamic>>(
        '/missions/$id/outlets',
        query: {'lat': ?lat, 'lng': ?lng},
      );

  /// Tableau de bord des relevés produits (chef : son équipe) : overview, stockouts, sales,
  /// prices ; période en dates de la structure.
  Future<Map<String, dynamic>> productInsights(
    String part, {
    required String from,
    required String to,
  }) => api.get<Map<String, dynamic>>(
    '/insights/products/$part',
    query: {'from': from, 'to': to},
  );

  /// Tournée optimisée depuis la position : points de vente en retard, ou ceux qui restent
  /// à visiter dans une mission de visites.
  Future<Map<String, dynamic>> outletRoute({
    required double lat,
    required double lng,
    String? missionId,
  }) => api.get<Map<String, dynamic>>(
    '/outlets/route',
    query: {'lat': lat, 'lng': lng, 'missionId': ?missionId},
  );

  Future<Map<String, dynamic>> outlet(String id) =>
      api.get<Map<String, dynamic>>('/outlets/$id');

  /// Visites d'un point de vente, les plus récentes d'abord ; `mine` : celles de l'agent.
  Future<Map<String, dynamic>> outletVisits(
    String id, {
    bool mine = false,
    int limit = 30,
  }) => api.get<Map<String, dynamic>>(
    '/outlets/$id/visits',
    query: {if (mine) 'mine': true, 'limit': limit},
  );

  /// Détail d'une visite : réponses, photos et relevé par produit.
  Future<Map<String, dynamic>> visitDetail(String submissionId) =>
      api.get<Map<String, dynamic>>('/outlets/visits/$submissionId');

  /// Dernier relevé de chaque produit d'un point de vente et évolution du stock.
  Future<List<dynamic>> outletReadings(String id) =>
      api.get<List<dynamic>>('/insights/products/outlets/$id');

  // Produits concurrents signalés depuis le terrain.

  /// Catalogue produits ; `side` : own (les nôtres) ou competitor (la concurrence).
  Future<List<dynamic>> products({String? side}) =>
      api.get<List<dynamic>>('/products', query: {'side': ?side});

  /// Signalement (idempotent sur clientId).
  Future<Map<String, dynamic>> createSuggestion(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/product-suggestions', body);

  /// Mes signalements, ceux à traiter d'abord.
  Future<List<dynamic>> suggestions() =>
      api.get<List<dynamic>>('/product-suggestions');

  // Prise de commande.

  /// Catalogue d'un point de vente, aux prix de son type de client.
  Future<Map<String, dynamic>> orderCatalog(String outletId) =>
      api.get<Map<String, dynamic>>(
        '/orders/catalog',
        query: {'outletId': outletId},
      );

  /// Formulaires remplis sur la période (statistiques), les plus utilisés d'abord.
  Future<Map<String, dynamic>> formStats({
    required String from,
    required String to,
  }) => api.get<Map<String, dynamic>>(
    '/form-stats',
    query: {'from': from, 'to': to},
  );

  /// Statistiques d'un formulaire : chaque champ résumé selon son type.
  Future<Map<String, dynamic>> formFieldStats(
    String typeId, {
    required String from,
    required String to,
  }) => api.get<Map<String, dynamic>>(
    '/form-stats/$typeId',
    query: {'from': from, 'to': to},
  );

  /// Commandes de la période : nombre et montant par statut.
  Future<Map<String, dynamic>> ordersSummary({
    required String from,
    required String to,
  }) => api.get<Map<String, dynamic>>(
    '/orders/summary',
    query: {'from': from, 'to': to},
  );

  /// Produits vendus (commandes livrées ou payées) de la période, les plus commandés d'abord.
  Future<Map<String, dynamic>> soldProducts({
    required String from,
    required String to,
  }) => api.get<Map<String, dynamic>>(
    '/orders/products',
    query: {'from': from, 'to': to},
  );

  /// Commande prise (prix calculés par le serveur) ; idempotente sur clientId.
  Future<Map<String, dynamic>> createOrder(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/orders', body);

  Future<Map<String, dynamic>> orders({String? outletId, int limit = 20}) =>
      api.get<Map<String, dynamic>>(
        '/orders',
        query: {'outletId': ?outletId, 'limit': limit},
      );

  Future<Map<String, dynamic>> order(String id) =>
      api.get<Map<String, dynamic>>('/orders/$id');

  // Vente en camionnette.

  /// « Mon camion » : stock, chargements à confirmer, journée, caisse (gardé hors ligne).
  Future<Map<String, dynamic>> myVan() =>
      api.get<Map<String, dynamic>>('/van-sales/me');

  /// Historique du camion, un onglet à la fois (sales, loads, transfers, losses, unloads) :
  /// liste paginée et totaux de la période.
  Future<Map<String, dynamic>> vanHistory(Map<String, dynamic> query) =>
      api.get<Map<String, dynamic>>('/van-sales/history', query: query);

  /// Vente directe depuis le camion (prix, stock et crédit vérifiés par le serveur) ;
  /// idempotente sur clientId.
  Future<Map<String, dynamic>> createSale(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/van-sales/sales', body);

  /// Paiement reçu d'un client ; idempotent sur clientId.
  Future<Map<String, dynamic>> createPayment(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/van-sales/payments', body);

  /// Ce que doit un point de vente et le crédit encore possible (gardé hors ligne).
  Future<Map<String, dynamic>> outletBalance(String outletId) =>
      api.get<Map<String, dynamic>>('/van-sales/outlets/$outletId/balance');

  // Dépannage entre camions (réseau nécessaire).

  /// Mes demandes et mes parts en cours (ou des 30 derniers jours).
  Future<List<dynamic>> transfers({String state = 'open'}) =>
      api.get<List<dynamic>>('/van-sales/transfers', query: {'state': state});

  /// Demandes de collègues que je peux aider, les plus proches d'abord.
  Future<List<dynamic>> nearbyTransfers() =>
      api.get<List<dynamic>>('/van-sales/transfers/nearby');

  Future<Map<String, dynamic>> transfer(String id) =>
      api.get<Map<String, dynamic>>('/van-sales/transfers/$id');

  /// Demande de dépannage ; idempotente sur clientId.
  Future<Map<String, dynamic>> createTransfer(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/van-sales/transfers', body);

  /// Je prends une part de la demande.
  Future<Map<String, dynamic>> acceptTransfer(
    String id,
    List<Map<String, dynamic>> lines,
  ) => api.post<Map<String, dynamic>>('/van-sales/transfers/$id/accept', {
    'lines': lines,
  });

  /// Le demandeur clôt sa demande.
  Future<Map<String, dynamic>> closeTransfer(String id) =>
      api.post<Map<String, dynamic>>('/van-sales/transfers/$id/close');

  /// J'abandonne ma part.
  Future<Map<String, dynamic>> releaseTransferLeg(String legId) =>
      api.post<Map<String, dynamic>>(
        '/van-sales/transfers/legs/$legId/release',
        {},
      );

  /// Remise sur place (code scanné) ; idempotente sur clientId.
  Future<Map<String, dynamic>> handoverTransfer(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/van-sales/transfers/handover', body);

  // Vente d'urgence hors zone.

  /// Clients de toute la structure, par nom ou les plus proches d'une position.
  Future<List<dynamic>> searchOutlets({String? q, double? lat, double? lng}) =>
      api.get<List<dynamic>>(
        '/van-sales/outlets/search',
        query: {'q': ?q, 'lat': ?lat, 'lng': ?lng},
      );

  /// Client hors zone choisi : ses informations, ses prix et son crédit.
  Future<Map<String, dynamic>> outOfZoneContext(String outletId) =>
      api.get<Map<String, dynamic>>('/van-sales/outlets/$outletId/out-of-zone');

  /// Casse ou perte dans le camion ; idempotente sur clientId.
  Future<Map<String, dynamic>> createLoss(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/stock/losses', body);

  /// Retour au dépôt, confirmé ensuite par un responsable ; idempotent sur clientId.
  Future<Map<String, dynamic>> createUnload(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/stock/unloads', body);

  /// Réception d'un chargement, avec les quantités réellement reçues.
  Future<Map<String, dynamic>> confirmMovement(
    String id,
    Map<String, dynamic> body,
  ) => api.post<Map<String, dynamic>>('/stock/movements/$id/confirm', body);

  /// Reçu PDF d'une vente ou d'une commande.
  Future<List<int>> receiptPdf(String orderId) async =>
      (await api.dio.get<List<int>>(
        '/van-sales/orders/$orderId/receipt',
        options: _bytes,
      )).data!;

  /// Livrée, payée ou annulée (motif obligatoire).
  Future<Map<String, dynamic>> changeOrderStatus(
    String id,
    String status, [
    String? comment,
  ]) => api.post<Map<String, dynamic>>('/orders/$id/status', {
    'status': status,
    if (comment != null && comment.isNotEmpty) 'comment': comment,
  });

  /// Formulaires proposés pour visiter un point de vente sans mission.
  Future<List<dynamic>> visitForms() =>
      api.get<List<dynamic>>('/outlets/visit-forms');

  /// Visite libre d'un point de vente (idempotente sur clientId).
  Future<void> visitOutlet(String id, Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/outlets/$id/visits', body);

  Future<Map<String, dynamic>> createOutlet(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/outlets', body);

  Future<Map<String, dynamic>> updateOutlet(
    String id,
    Map<String, dynamic> body,
  ) => api.patch<Map<String, dynamic>>('/outlets/$id', body);

  Future<Map<String, dynamic>> changeOutletStatus(
    String id,
    String status,
    String? comment,
  ) => api.post<Map<String, dynamic>>('/outlets/$id/status', {
    'status': status,
    if (comment != null && comment.isNotEmpty) 'comment': comment,
  });

  Future<List<AppNotification>> notifications() async =>
      (await api.get<List<dynamic>>('/notifications'))
          .map((n) => AppNotification.fromJson(n as Map<String, dynamic>))
          .toList();

  Future<void> markAllRead() => api.post<void>('/notifications/read-all');

  // --- Chef d'équipe -------------------------------------------------------

  Future<List<LiveAgent>> live() async => (await api.get<List<dynamic>>(
    '/live',
  )).map((a) => LiveAgent.fromJson(a as Map<String, dynamic>)).toList();

  /// Itinéraire complet d'une journée (chef : agents de son groupe).
  Future<List<TrackPoint>> track(String dayId) async =>
      (await api.get<List<dynamic>>(
        '/days/$dayId/positions',
      )).map((p) => TrackPoint.fromJson(p as Map<String, dynamic>)).toList();

  /// Mes gains : estimation de la période en cours et paies validées.
  Future<MyPay> myPay() async =>
      MyPay.fromJson(await api.get<Map<String, dynamic>>('/pay/me'));

  /// Chef d'équipe : estimation de la période en cours pour son équipe.
  Future<CurrentPay> teamPay() async =>
      CurrentPay.fromJson(await api.get<Map<String, dynamic>>('/pay/current'));

  Future<List<TeamMember>> team() async =>
      ((await api.get<Map<String, dynamic>>(
                '/users',
                query: {'role': 'agent', 'limit': 200},
              ))['items']
              as List)
          .map((u) => TeamMember.fromJson(u as Map<String, dynamic>))
          .where((u) => u.isActive)
          .toList();

  /// Zones des groupes du chef : identifiant → nom et places.
  Future<List<Zone>> leaderZones() async => (await api.get<List<dynamic>>(
    '/zones',
  )).map((z) => Zone.fromJson(z as Map<String, dynamic>)).toList();

  Future<List<PendingRequest>> pendingRequests() async =>
      ((await api.get<Map<String, dynamic>>(
                '/zone-requests',
                query: {'status': 'pending', 'limit': 100},
              ))['items']
              as List)
          .map((r) => PendingRequest.fromJson(r as Map<String, dynamic>))
          .toList();

  Future<void> decide(
    String requestId, {
    required bool approve,
    String? reason,
  }) => api.post<Map<String, dynamic>>('/zone-requests/$requestId/decision', {
    'approve': approve,
    if (reason != null && reason.isNotEmpty) 'reason': reason,
  });

  /// Bilan d'une journée de l'équipe (aujourd'hui par défaut).
  Future<DailyReport> dailyReport({
    DateTime? date,
  }) async => DailyReport.fromJson(
    await api.get<Map<String, dynamic>>(
      '/reports/daily',
      query: {
        if (date != null)
          'date':
              '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
      },
    ),
  );

  /// Message du chef à toute son équipe, ou à des agents choisis. Renvoie le nombre de destinataires.
  Future<int> sendTeamMessage(String body, {List<String>? agentIds}) async =>
      ((await api.post<Map<String, dynamic>>('/team-messages', {
                'body': body,
                if (agentIds != null && agentIds.isNotEmpty)
                  'agentIds': agentIds,
              }))['recipients']
              as num)
          .toInt();

  /// Centre d'alertes du chef : en cours (open) ou refermées (resolved).
  Future<List<AgentAlert>> alerts({String status = 'open'}) async =>
      (await api.get<List<dynamic>>(
        '/alerts',
        query: {
          'status': status,
          if (status == 'resolved')
            'from': DateTime.now()
                .subtract(const Duration(days: 7))
                .toUtc()
                .toIso8601String(),
        },
      )).map((a) => AgentAlert.fromJson(a as Map<String, dynamic>)).toList();

  /// « Je m'en occupe », avec une note facultative.
  /// Clôture d'une alerte sécurité par le chef.
  Future<void> closeAlert(String id, {String? note}) =>
      api.post<Map<String, dynamic>>('/alerts/$id/close', {
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  /// Alerte sécurité de l'agent en cours (null : aucune).
  Future<AgentAlert?> currentSos() async {
    final json = await api.get<Object?>('/safety/sos');
    return json is Map<String, dynamic> && json['id'] != null
        ? AgentAlert.fromJson(json)
        : null;
  }

  Future<AgentAlert> raiseSos({
    double? lat,
    double? lng,
    double? accuracy,
    String? message,
  }) async => AgentAlert.fromJson(
    await api.post<Map<String, dynamic>>('/safety/sos', {
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (accuracy != null) 'accuracy': accuracy,
      if (message != null && message.trim().isNotEmpty)
        'message': message.trim(),
    }),
  );

  Future<void> cancelSos() => api.post<void>('/safety/sos/cancel');

  Future<void> acknowledgeAlert(String id, {String? note}) =>
      api.post<Map<String, dynamic>>('/alerts/$id/ack', {
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  Future<void> reassign(String agentId, String zoneId) =>
      api.post<Map<String, dynamic>>('/zone-requests/reassign', {
        'agentId': agentId,
        'zoneId': zoneId,
      });

  // --- Chef d'équipe : missions --------------------------------------------

  Future<List<MissionType>> missionTypes() async =>
      (await api.get<List<dynamic>>(
        '/mission-types',
      )).map((t) => MissionType.fromJson(t as Map<String, dynamic>)).toList();

  /// Groupes dirigés par le chef (vide si la formule n'inclut pas les groupes).
  Future<List<TeamGroup>> leaderGroups() async {
    try {
      return (await api.get<List<dynamic>>(
        '/groups',
      )).map((g) => TeamGroup.fromJson(g as Map<String, dynamic>)).toList();
    } catch (error) {
      final e = ApiException.from(error);
      if (e.status == 402) return [];
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createMission(Map<String, dynamic> body) =>
      api.post<Map<String, dynamic>>('/missions', body);

  Future<Map<String, dynamic>> updateMission(
    String id,
    Map<String, dynamic> body,
  ) => api.patch<Map<String, dynamic>>('/missions/$id', body);

  /// Mission en validation manuelle : atteinte ou échouée.
  Future<void> setMissionResult(String id, {required bool achieved}) =>
      api.post<Map<String, dynamic>>('/missions/$id/result', {
        'achieved': achieved,
      });

  /// Suppression définitive (refusée si des formulaires ont été reçus).
  Future<void> deleteMission(String id) => api.delete<void>('/missions/$id');

  // --- Chef d'équipe : rémunération ----------------------------------------

  Future<List<PayRunSummary>> payRuns() async => (await api.get<List<dynamic>>(
    '/pay/runs',
  )).map((r) => PayRunSummary.fromJson(r as Map<String, dynamic>)).toList();

  Future<PayRunDetail> payRun(String id) async => PayRunDetail.fromJson(
    await api.get<Map<String, dynamic>>('/pay/runs/$id'),
  );

  /// Proposition d'ajustement (prime ou retenue), décidée par l'administrateur.
  Future<void> proposeAdjustment(
    String runId, {
    required String userId,
    required int amount,
    required String reason,
  }) => api.post<Map<String, dynamic>>('/pay/runs/$runId/adjustments', {
    'userId': userId,
    'amount': amount,
    'reason': reason,
  });

  Future<void> rejectSubmission(String submissionId, String reason) =>
      api.post<Map<String, dynamic>>('/submissions/$submissionId/reject', {
        'reason': reason,
      });
}

final _bytes = Options(responseType: ResponseType.bytes);
