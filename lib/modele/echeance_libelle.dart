import 'echeance.dart';
import 'tache.dart';

const _jours = [
  'lundi',
  'mardi',
  'mercredi',
  'jeudi',
  'vendredi',
  'samedi',
  'dimanche',
];

String libelleEcheance(Echeance echeance) => switch (echeance) {
  AucuneEcheance() => 'sans échéance',
  EcheanceDate(:final date) => 'pour le ${date.day}/${date.month}',
  EcheanceHebdomadaire(:final jour) => 'chaque ${_jours[jour - 1]}',
};

bool estEnRetard(Tache tache, {required DateTime aujourdhui}) {
  if (tache.faite) return false;
  return switch (tache.echeance) {
    EcheanceDate(:final date) => date.isBefore(
      DateTime(aujourdhui.year, aujourdhui.month, aujourdhui.day),
    ),
    AucuneEcheance() || EcheanceHebdomadaire() => false,
  };
}
