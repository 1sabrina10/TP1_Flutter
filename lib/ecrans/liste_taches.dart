import 'dart:convert';

// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:mes_taches/donnees/exemples.dart';
import 'package:mes_taches/modele/taches.dart';
import 'package:mes_taches/widgets/tuile_tache.dart';

enum Filtre { toutes, aFaire, faites }

class ListeTaches extends StatefulWidget {
  const ListeTaches({super.key});

  @override
  State<ListeTaches> createState() => _ListeTachesState();
}

class _ListeTachesState extends State<ListeTaches> {
  late List<Tache> _taches;
  Filtre _filtre = Filtre.toutes;
  int _compteurId = 0;

  @override
  void initState() {
    super.initState();
    final liste = jsonDecode(tachesExempleJson) as List<dynamic>;
    _taches = [
      for (final j in liste) tacheDepuisJson(j as Map<String, Object?>),
    ];
  }

  List<Tache> get _visibles => switch (_filtre) {
    Filtre.toutes => _taches,
    Filtre.aFaire => _taches.where((t) => !t.faite).toList(),
    Filtre.faites => _taches.where((t) => t.faite).toList(),
  };

  String get _messageVide => switch (_filtre) {
    Filtre.toutes => 'Aucune tâche',
    Filtre.aFaire => 'Aucune tâche à faire',
    Filtre.faites => 'Aucune tâche faite',
  };

  void _ajouter() {
    setState(() {
      _compteurId++;
      _taches.add(
        Tache(id: 'ajout-$_compteurId', titre: 'Tâche d\'exemple $_compteurId'),
      );
    });
  }

  void _cocher(Tache tache) {
    final i = _taches.indexWhere((t) => t.id == tache.id);
    setState(() {
      _taches[i] = tache.copierAvec(faite: !tache.faite);
    });
  }

  @override
  Widget build(BuildContext context) {
    final nbAFaire = aFaire(_taches).length;
    final visibles = _visibles;
    final aujourdhui = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes tâches')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouter,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('$nbAFaire à faire'),
          ),
          SegmentedButton<Filtre>(
            segments: const [
              ButtonSegment(value: Filtre.toutes, label: Text('Toutes')),
              ButtonSegment(value: Filtre.aFaire, label: Text('À faire')),
              ButtonSegment(value: Filtre.faites, label: Text('Faites')),
            ],
            selected: {_filtre},
            onSelectionChanged: (s) => setState(() => _filtre = s.first),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: visibles.isEmpty
                ? Center(child: Text(_messageVide))
                : ListView.builder(
                    itemCount: visibles.length,
                    itemBuilder: (context, index) {
                      final t = visibles[index];
                      return TuileTache(
                        tache: t,
                        aujourdhui: aujourdhui,
                        onCocher: () => _cocher(t),
                        onOuvrir: () {},
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
