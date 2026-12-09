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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'description': description,
      'moduleId': moduleId,
      'dateLimite': dateLimite.toIso8601String(),
      'termine': termine,
    };
  }

  factory Travail.fromJson(Map<String, dynamic> json) {
    return Travail(
      id: json['id'],
      titre: json['titre'],
      description: json['description'],
      moduleId: json['moduleId'],
      dateLimite: DateTime.parse(json['dateLimite']),
      termine: json['termine'],
    );
  }
}