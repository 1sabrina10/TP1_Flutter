// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mes_taches/ecrans/liste_taches.dart';
import 'package:mes_taches/modele/taches.dart';
import 'package:mes_taches/widgets/tuile_tache.dart';

void main() {
  testWidgets('cocher puis décocher une tâche met à jour le compteur', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

    expect(find.text('5 à faire'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).at(1));
    await tester.pump();
    expect(find.text('4 à faire'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).at(1));
    await tester.pump();
    expect(find.text('5 à faire'), findsOneWidget);
  });

  testWidgets('le filtre Faites ne montre que les tâches faites', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

    await tester.tap(find.text('Faites'));
    await tester.pump();

    expect(find.text('Installer Flutter'), findsOneWidget);
    expect(find.text('Relire le CM 01'), findsNothing);
    expect(find.text('5 à faire'), findsOneWidget);
  });

  testWidgets('avec le filtre À faire, cocher une tâche la fait disparaître', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

    await tester.tap(find.text('À faire'));
    await tester.pump();
    expect(find.text('Relire le CM 01'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('Relire le CM 01'), findsNothing);
    expect(find.text('4 à faire'), findsOneWidget);
  });

  testWidgets('décocher depuis Faites la fait réapparaître dans À faire', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

    await tester.tap(find.text('Faites'));
    await tester.pump();
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(find.text('Installer Flutter'), findsNothing);

    await tester.tap(find.text('À faire'));
    await tester.pump();
    expect(find.text('Installer Flutter'), findsOneWidget);
    expect(find.text('6 à faire'), findsOneWidget);
  });

  testWidgets('la tuile signale le retard avec une date fixe', (tester) async {
    final tache = Tache(
      id: 'a',
      titre: 'X',
      echeance: EcheanceDate(DateTime(2026, 12, 9)),
    );

    Future<Color?> couleurSousTitre(DateTime aujourdhui) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TuileTache(
              tache: tache,
              aujourdhui: aujourdhui,
              onCocher: () {},
              onOuvrir: () {},
            ),
          ),
        ),
      );
      return tester.widget<Text>(find.text('pour le 9/12')).style?.color;
    }

    expect(await couleurSousTitre(DateTime(2026, 12, 10)), isNotNull);
    expect(await couleurSousTitre(DateTime(2026, 12, 9)), isNull);
  });

  testWidgets('la tuile barre le titre d\'une tâche faite', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TuileTache(
            tache: Tache(id: 'a', titre: 'X', faite: true),
            aujourdhui: DateTime(2026, 12, 10),
            onCocher: () {},
            onOuvrir: () {},
          ),
        ),
      ),
    );
    expect(
      tester.widget<Text>(find.text('X')).style?.decoration,
      TextDecoration.lineThrough,
    );
  });

  testWidgets('message centré quand le filtre ne retient aucune tâche', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

    await tester.tap(find.text('Faites'));
    await tester.pump();
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('Aucune tâche faite'), findsOneWidget);
  });

  for (final largeur in [360.0, 600.0, 1280.0]) {
    testWidgets('aucun débordement à ${largeur.toInt()} px', (tester) async {
      tester.view.physicalSize = Size(largeur, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ListeTaches()));

      expect(tester.takeException(), isNull);
    });
  }
}
