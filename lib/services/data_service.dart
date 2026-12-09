import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/module.dart';
import '../models/travail.dart';

class DataService {
  static List<Module> modules = [
    Module(id: 1, nom: 'Programmation'),
    Module(id: 2, nom: 'Base de données'),
    Module(id: 3, nom: 'Réseautique'),
    Module(id: 4, nom: 'Windows Server'),
    Module(id: 5, nom: 'Développement applications'),
  ];

  static List<Travail> travaux = [];

  // Sauvegarder les données
  static Future<void> sauvegarder() async {
    final prefs = SharedPreferencesAsync();

    await prefs.setString(
      'modules',
      jsonEncode(modules.map((m) => m.toJson()).toList()),
    );

    await prefs.setString(
      'travaux',
      jsonEncode(travaux.map((t) => t.toJson()).toList()),
    );
  }

  // Charger les données
  static Future<void> charger() async {
    final prefs = SharedPreferencesAsync();

    final modulesJson = await prefs.getString('modules');
    final travauxJson = await prefs.getString('travaux');

    if (modulesJson != null) {
      modules = (jsonDecode(modulesJson) as List)
          .map((m) => Module.fromJson(m))
          .toList();
    }

    if (travauxJson != null) {
      travaux = (jsonDecode(travauxJson) as List)
          .map((t) => Travail.fromJson(t))
          .toList();
    }
  }
}
