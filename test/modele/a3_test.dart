import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/modele/taches.dart';

void main() {
  test('bilan d\'une collection vide', () {
    expect(bilan([]), (faites: 0, total: 0));
  });

  test('bilan compte les tâches faites et le total', () {
    final taches = [
      Tache(id: '1', titre: 'A', faite: true),
      Tache(id: '2', titre: 'B'),
      Tache(id: '3', titre: 'C'),
    ];
    expect(bilan(taches), (faites: 1, total: 3));
  });

  test('aFaire : exemple du sujet, filtre et ordre', () {
    final courses = Tache(id: '1', titre: 'Courses', priorite: Priorite.basse);
    final dentiste = Tache(id: '2', titre: 'Dentiste');
    final passeport = Tache(
      id: '3',
      titre: 'Passeport',
      priorite: Priorite.haute,
    );
    final installer = Tache(
      id: '4',
      titre: 'Installer',
      priorite: Priorite.haute,
      faite: true,
    );
    final banque = Tache(id: '5', titre: 'Banque');

    final tous = [courses, dentiste, passeport, installer, banque];

    expect(aFaire(tous), [passeport, banque, dentiste, courses]);
    expect(aFaire(tous, auMoins: Priorite.normale), [
      passeport,
      banque,
      dentiste,
    ]);
  });

  test('aFaire ne modifie pas la collection reçue', () {
    final a = Tache(id: '1', titre: 'Zoo');
    final b = Tache(id: '2', titre: 'Arbre');
    final entree = [a, b];

    aFaire(entree);

    expect(entree, [a, b]);
  });
}
