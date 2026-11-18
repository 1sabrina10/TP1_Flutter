import 'echeance.dart';
import 'priorite.dart';

class Tache {
  Tache({
    required this.id,
    required this.titre,
    this.priorite = Priorite.normale,
    this.echeance = const AucuneEcheance(),
    this.note,
    this.faite = false,
  }) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'ne peut pas être vide');
    }
    if (titre.isEmpty) {
      throw ArgumentError.value(titre, 'titre', 'ne peut pas être vide');
    }
  }

  final String id;
  final String titre;
  final Priorite priorite;
  final Echeance echeance;
  final String? note;
  final bool faite;

  Tache copierAvec({
    String? titre,
    Priorite? priorite,
    Echeance? echeance,
    String? note,
    bool? faite,
    bool supprimerNote = false,
  }) {
    return Tache(
      id: id,
      titre: titre ?? this.titre,
      priorite: priorite ?? this.priorite,
      echeance: echeance ?? this.echeance,
      note: supprimerNote ? null : (note ?? this.note),
      faite: faite ?? this.faite,
    );
  }
}
