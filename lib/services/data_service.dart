import '../models/module.dart';
import '../models/travail.dart';

class DataService {
  static List<Module> modules = [
    Module(id: 1, nom: 'Programmation'),
    Module(id: 2, nom: 'Base de donnees'),
    Module(id: 3, nom: 'Reseautique'),
    Module(id: 4, nom: 'Windows Server'),
    Module(id: 5, nom: 'Developpement applications'),
  ];

  static List<Travail> travaux = [];
}
