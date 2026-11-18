import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  test('EcheanceDate ignore l\'heure', () {
    final e = EcheanceDate(DateTime(2026, 12, 1, 18, 45));
    expect(e.date, DateTime(2026, 12, 1));
  });

  test('EcheanceHebdomadaire accepte les jours 1 à 7', () {
    expect(EcheanceHebdomadaire(1).jour, 1);
    expect(EcheanceHebdomadaire(7).jour, 7);
  });

  test('EcheanceHebdomadaire refuse le jour 0', () {
    expect(() => EcheanceHebdomadaire(0), throwsArgumentError);
  });

  test('EcheanceHebdomadaire refuse le jour 8', () {
    expect(() => EcheanceHebdomadaire(8), throwsArgumentError);
  });
}
