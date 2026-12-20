import 'package:intl/intl.dart';

/// Locale pour le formatage des DATES (noms de jours/mois, heures) et des libellés
/// relatifs (« il y a… »). Piloté par `LocaleController` (défaut : français).
/// Les nombres et montants restent en `fr_FR` (FCFA), indépendamment de la langue.
String dateLocale = 'fr_FR';

/// Met à jour la locale des dates selon la langue de l'app (`fr` / `en`).
void setDateLocale(String languageCode) =>
    dateLocale = languageCode == 'en' ? 'en_US' : 'fr_FR';

bool get _en => dateLocale == 'en_US';

String formatDuration(Duration d) {
  final total = d.isNegative ? Duration.zero : d;
  final h = total.inHours;
  final m = total.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = total.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h h $m' : '$m:$s';
}

/// Durée courte pour un libellé : « 3 h 12 », « 30 min ».
String formatShortDuration(Duration d) {
  final total = d.isNegative ? Duration.zero : d;
  final h = total.inHours;
  final m = total.inMinutes.remainder(60);
  return h > 0 ? '$h h ${m.toString().padLeft(2, '0')}' : '$m min';
}

String formatTime(DateTime d) => DateFormat.Hm(dateLocale).format(d);

String formatDay(DateTime d) =>
    toBeginningOfSentenceCase(DateFormat('EEEE d MMMM', dateLocale).format(d));

String formatShortDate(DateTime d) => DateFormat('d MMM', dateLocale).format(d);

/// Les nombres (et donc les montants) gardent le groupage français.
String formatNumber(num v) => NumberFormat.decimalPattern('fr_FR').format(v);

/// « 54 750 FCFA » ; le franc CFA (XOF) s'affiche comme on le dit sur le terrain.
String formatMoney(num v, [String currency = 'XOF']) =>
    '${formatNumber(v)}\u00a0${currency == 'XOF' || currency == 'XAF' ? 'FCFA' : currency}';

/// « 1 oct. → 31 oct. »
String formatRange(DateTime start, DateTime end) =>
    '${formatShortDate(start)} → ${formatShortDate(end)}';

/// « à l'instant », « il y a 5 min », « il y a 2 h » (ou l'équivalent anglais).
String formatAgo(DateTime d, [DateTime? now]) {
  final diff = (now ?? DateTime.now()).difference(d);
  if (diff.inSeconds < 45) return _en ? 'just now' : "à l'instant";
  if (diff.inMinutes < 60) {
    return _en ? '${diff.inMinutes} min ago' : 'il y a ${diff.inMinutes} min';
  }
  if (diff.inHours < 24) {
    return _en ? '${diff.inHours} h ago' : 'il y a ${diff.inHours} h';
  }
  return _en ? 'on ${formatShortDate(d)}' : 'le ${formatShortDate(d)}';
}

String greeting([DateTime? now]) {
  final morning = (now ?? DateTime.now()).hour < 18;
  return _en
      ? (morning ? 'Good morning' : 'Good evening')
      : (morning ? 'Bonjour' : 'Bonsoir');
}

/// Durée de travail : 480 → « 8 h », 450 → « 7 h 30 », 30 → « 30 min ».
String formatWorkday(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return '$m min';
  return m == 0 ? '$h h' : '$h h ${m.toString().padLeft(2, '0')}';
}
