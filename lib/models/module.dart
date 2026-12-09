class Module {
  int id;
  String nom;

  Module({
    required this.id,
    required this.nom,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
    };
  }

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      id: json['id'],
      nom: json['nom'],
    );
  }
}