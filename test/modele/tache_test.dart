import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  test('une tâche a des valeurs par défaut', () {
    final t = Tache(id: 'a', titre: 'Lire');
    expect(t.priorite, Priorite.normale);
    expect(t.echeance, isA<AucuneEcheance>());
    expect(t.note, isNull);
    expect(t.faite, isFalse);
  });

  test('un identifiant vide est refusé', () {
    expect(() => Tache(id: '', titre: 'Lire'), throwsArgumentError);
  });

  test('un titre vide est refusé', () {
    expect(() => Tache(id: 'a', titre: ''), throwsArgumentError);
  });

  test('copierAvec change seulement ce qui est demandé', () {
    final t = Tache(id: 'a', titre: 'Lire', note: 'chap 3');
    final copie = t.copierAvec(faite: true);
    expect(copie.faite, isTrue);
    expect(copie.id, 'a');
    expect(copie.titre, 'Lire');
    expect(copie.note, 'chap 3');
  });

  test('copierAvec peut retirer la note', () {
    final t = Tache(id: 'a', titre: 'Lire', note: 'chap 3');
    expect(t.copierAvec(supprimerNote: true).note, isNull);
  });

  test('copierAvec laisse l\'originale inchangée', () {
    final t = Tache(id: 'a', titre: 'Lire');
    t.copierAvec(titre: 'Autre', faite: true);
    expect(t.titre, 'Lire');
    expect(t.faite, isFalse);
  });
}
