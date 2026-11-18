import 'priorite.dart';
import 'tache.dart';

({int faites, int total}) bilan(Iterable<Tache> taches) {
  final faites = taches.where((t) => t.faite).length;
  return (faites: faites, total: taches.length);
}

List<Tache> aFaire(
  Iterable<Tache> taches, {
  Priorite auMoins = Priorite.basse,
}) {
  final liste = taches
      .where((t) => !t.faite && t.priorite.index >= auMoins.index)
      .toList();

  liste.sort((a, b) {
    if (a.priorite != b.priorite) {
      return b.priorite.index - a.priorite.index;
    }
    return a.titre.compareTo(b.titre);
  });

  return liste;
}
