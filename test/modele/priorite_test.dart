import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  test('les trois codes sont reconnus', () {
    expect(prioriteDepuisCode('low'), Priorite.basse);
    expect(prioriteDepuisCode('normal'), Priorite.normale);
    expect(prioriteDepuisCode('high'), Priorite.haute);
  });

  test('un code inconnu donne null', () {
    expect(prioriteDepuisCode('urgent'), isNull);
    expect(prioriteDepuisCode('High'), isNull);
    expect(prioriteDepuisCode(''), isNull);
  });

  test('les libellés sont corrects', () {
    expect(Priorite.basse.libelle, 'Basse');
    expect(Priorite.normale.libelle, 'Normale');
    expect(Priorite.haute.libelle, 'Haute');
  });

  test('l\'ordre est basse, normale, haute', () {
    expect(Priorite.basse.index < Priorite.normale.index, isTrue);
    expect(Priorite.normale.index < Priorite.haute.index, isTrue);
  });
}
