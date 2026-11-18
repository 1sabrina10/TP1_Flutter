// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:mes_taches/modele/taches.dart';

class TuileTache extends StatelessWidget {
  const TuileTache({
    super.key,
    required this.tache,
    required this.aujourdhui,
    required this.onCocher,
    required this.onOuvrir,
  });

  final Tache tache;
  final DateTime aujourdhui;
  final VoidCallback onCocher;
  final VoidCallback onOuvrir;

  Color _couleurPriorite() => switch (tache.priorite) {
    Priorite.basse => Colors.grey,
    Priorite.normale => Colors.orange,
    Priorite.haute => Colors.red,
  };

  @override
  Widget build(BuildContext context) {
    final enRetard = estEnRetard(tache, aujourdhui: aujourdhui);

    return ListTile(
      onTap: onOuvrir,
      leading: Checkbox(value: tache.faite, onChanged: (_) => onCocher()),
      title: Text(
        tache.titre,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          decoration: tache.faite ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        libelleEcheance(tache.echeance),
        style: TextStyle(
          color: enRetard ? Theme.of(context).colorScheme.error : null,
        ),
      ),
      trailing: Icon(
        Icons.flag,
        color: _couleurPriorite(),
        semanticLabel: tache.priorite.libelle,
      ),
    );
  }
}
