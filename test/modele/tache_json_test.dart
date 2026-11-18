import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  test('document valide sans échéance ni note', () {
    final t = tacheDepuisJson({
      'id': 't1',
      'title': 'Installer Flutter',
      'priority': 'high',
      'done': true,
    });
    expect(t.id, 't1');
    expect(t.priorite, Priorite.haute);
    expect(t.faite, isTrue);
    expect(t.echeance, isA<AucuneEcheance>());
    expect(t.note, isNull);
  });

  test('document valide avec échéance et note', () {
    final t = tacheDepuisJson({
      'id': 't2',
      'title': 'Payer le loyer',
      'priority': 'low',
      'done': false,
      'due': '2026-12-01',
      'note': 'virement',
    });
    expect((t.echeance as EcheanceDate).date, DateTime(2026, 12, 1));
    expect(t.note, 'virement');
  });

  test('due et note à null donnent aucune échéance et aucune note', () {
    final t = tacheDepuisJson({
      'id': 't3',
      'title': 'Lire',
      'priority': 'low',
      'done': false,
      'due': null,
      'note': null,
    });
    expect(t.echeance, isA<AucuneEcheance>());
    expect(t.note, isNull);
  });

  test('une clé inconnue est ignorée', () {
    final t = tacheDepuisJson({
      'id': 't4',
      'title': 'Lire',
      'priority': 'low',
      'done': false,
      'couleur': 'rouge',
    });
    expect(t.id, 't4');
  });

  // Un document valide, auquel on change une seule clé à chaque test.
  Map<String, Object?> doc(String cle, Object? valeur) => {
    'id': 't1',
    'title': 'Lire',
    'priority': 'low',
    'done': false,
    cle: valeur,
  };

  test('id vide refusé', () {
    expect(() => tacheDepuisJson(doc('id', '')), throwsFormatException);
  });

  test('title vide refusé', () {
    expect(() => tacheDepuisJson(doc('title', '')), throwsFormatException);
  });

  test('priority inconnue refusée', () {
    expect(
      () => tacheDepuisJson(doc('priority', 'urgent')),
      throwsFormatException,
    );
  });

  test('done qui n\'est pas un booléen refusé', () {
    expect(() => tacheDepuisJson(doc('done', 'non')), throwsFormatException);
  });

  test('due illisible refusée', () {
    expect(() => tacheDepuisJson(doc('due', 'abc')), throwsFormatException);
  });

  test('due inexistante (31 février) refusée', () {
    expect(
      () => tacheDepuisJson(doc('due', '2026-02-31')),
      throwsFormatException,
    );
  });

  test('note du mauvais type refusée', () {
    expect(() => tacheDepuisJson(doc('note', 42)), throwsFormatException);
  });

  test('clé obligatoire absente refusée', () {
    expect(
      () => tacheDepuisJson({'id': 't1', 'title': 'Lire', 'done': false}),
      throwsFormatException,
    );
  });
}
