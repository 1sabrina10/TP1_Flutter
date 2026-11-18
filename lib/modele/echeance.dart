sealed class Echeance {
  const Echeance();
}

class AucuneEcheance extends Echeance {
  const AucuneEcheance();
}

class EcheanceDate extends Echeance {
  EcheanceDate(DateTime date)
    : date = DateTime(date.year, date.month, date.day);

  final DateTime date;
}

class EcheanceHebdomadaire extends Echeance {
  EcheanceHebdomadaire(this.jour) {
    if (jour < 1 || jour > 7) {
      throw ArgumentError.value(jour, 'jour', 'doit être compris entre 1 et 7');
    }
  }

  final int jour;
}
