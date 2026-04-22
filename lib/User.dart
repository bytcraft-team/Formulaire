class User {
  final String nom;
  final int? age;
  final String genre;
  final List<String> competence;
  final DateTime? dateNaiss;
  final double niveauCompetence;
  final String? ville;

  User({
    required this.nom,
    this.age,
    required this.genre,
    required this.competence,
    required this.dateNaiss,
    required this.niveauCompetence,
    required this.ville,
  });
}