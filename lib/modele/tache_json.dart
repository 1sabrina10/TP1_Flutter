import 'echeance.dart';
import 'priorite.dart';
import 'tache.dart';

Tache tacheDepuisJson(Map<String, Object?> json) {
  final id = json['id'];
  if (id is! String || id.isEmpty) {
    throw const FormatException('Identifiant invalide');
  }

  final titre = json['title'];
  if (titre is! String || titre.isEmpty) {
    throw const FormatException('Titre invalide');
  }

  final code = json['priority'];
  if (code is! String) {
    throw const FormatException('Priorité invalide');
  }
  final priorite = prioriteDepuisCode(code);
  if (priorite == null) {
    throw const FormatException('Priorité inconnue');
  }

  final faite = json['done'];
  if (faite is! bool) {
    throw const FormatException('État invalide');
  }

  Echeance echeance = const AucuneEcheance();
  final due = json['due'];
  if (due != null) {
    if (due is! String) {
      throw const FormatException('Échéance invalide');
    }
    echeance = EcheanceDate(_dateDepuisChaine(due));
  }

  String? note;
  final brute = json['note'];
  if (brute != null) {
    if (brute is! String) {
      throw const FormatException('Note invalide');
    }
    note = brute;
  }

  return Tache(
    id: id,
    titre: titre,
    priorite: priorite,
    echeance: echeance,
    note: note,
    faite: faite,
  );
}

DateTime _dateDepuisChaine(String texte) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(texte);
  if (m == null) {
    throw const FormatException('Date illisible');
  }
  final annee = int.parse(m[1]!);
  final mois = int.parse(m[2]!);
  final jour = int.parse(m[3]!);

  final date = DateTime(annee, mois, jour);
  if (date.year != annee || date.month != mois || date.day != jour) {
    throw const FormatException('Date inexistante');
  }
  return date;
}
