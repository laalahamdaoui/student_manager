class Travail {
  int id;
  String titre;
  String description;
  int moduleId;
  DateTime dateLimite;
  bool termine;

  Travail({
    required this.id,
    required this.titre,
    required this.description,
    required this.moduleId,
    required this.dateLimite,
    this.termine = false,
  });
}
