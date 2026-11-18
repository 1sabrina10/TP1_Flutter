import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  group('libelleEcheance', () {
    test('sans échéance', () {
      expect(libelleEcheance(const AucuneEcheance()), 'sans échéance');
    });

    test('date : jour/mois sans zéro initial', () {
      expect(
        libelleEcheance(EcheanceDate(DateTime(2026, 12, 1))),
        'pour le 1/12',
      );
      expect(
        libelleEcheance(EcheanceDate(DateTime(2026, 3, 25))),
        'pour le 25/3',
      );
    });

    test('hebdomadaire : jour en minuscules', () {
      expect(libelleEcheance(EcheanceHebdomadaire(1)), 'chaque lundi');
      expect(libelleEcheance(EcheanceHebdomadaire(6)), 'chaque samedi');
      expect(libelleEcheance(EcheanceHebdomadaire(7)), 'chaque dimanche');
    });
  });

  group('estEnRetard', () {
    final jourJ = DateTime(2026, 12, 10);
    final veille = EcheanceDate(DateTime(2026, 12, 9));

    test('veille, non faite, le jour J à 15 h : en retard', () {
      final t = Tache(id: 'a', titre: 'X', echeance: veille);
      expect(estEnRetard(t, aujourdhui: DateTime(2026, 12, 10, 15)), isTrue);
    });

    test('veille, faite : jamais en retard', () {
      final t = Tache(id: 'a', titre: 'X', echeance: veille, faite: true);
      expect(estEnRetard(t, aujourdhui: DateTime(2026, 12, 10, 15)), isFalse);
    });

    test(
      'échéance le jour J à 8 h, non faite, le jour J à 18 h : pas en retard',
      () {
        final t = Tache(
          id: 'a',
          titre: 'X',
          echeance: EcheanceDate(DateTime(2026, 12, 10, 8)),
        );
        expect(estEnRetard(t, aujourdhui: DateTime(2026, 12, 10, 18)), isFalse);
      },
    );

    test('échéance dans le futur : pas en retard', () {
      final t = Tache(
        id: 'a',
        titre: 'X',
        echeance: EcheanceDate(DateTime(2026, 12, 11)),
      );
      expect(estEnRetard(t, aujourdhui: jourJ), isFalse);
    });

    test('sans échéance : jamais en retard', () {
      final t = Tache(id: 'a', titre: 'X');
      expect(estEnRetard(t, aujourdhui: DateTime(2030, 1, 1)), isFalse);
    });

    test('hebdomadaire : jamais en retard', () {
      final t = Tache(id: 'a', titre: 'X', echeance: EcheanceHebdomadaire(1));
      for (var j = 1; j <= 7; j++) {
        expect(estEnRetard(t, aujourdhui: DateTime(2026, 12, j)), isFalse);
      }
    });

    test('retard à la frontière de minuit', () {
      final t = Tache(id: 'a', titre: 'X', echeance: veille);
      expect(
        estEnRetard(t, aujourdhui: DateTime(2026, 12, 9, 23, 59)),
        isFalse,
      );
      expect(estEnRetard(t, aujourdhui: DateTime(2026, 12, 10, 0, 0)), isTrue);
    });
  });
}
