import 'ajout_module_page.dart';

import 'package:flutter/material.dart';

import '../services/data_service.dart';
import '../models/module.dart';

class ModulesPage extends StatefulWidget {
  const ModulesPage({super.key});

  @override
  State<ModulesPage> createState() => _ModulesPageState();
}

class _ModulesPageState extends State<ModulesPage> {
  void modifierModule(Module module) async {
    final controller = TextEditingController(text: module.nom);

    final nouveauNom = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Modifier le module'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Nom du module'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, controller.text.trim());
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (nouveauNom != null && nouveauNom.isNotEmpty) {
  setState(() {
    module.nom = nouveauNom;
  });

  await DataService.sauvegarder();
}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes modules'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,

        onPressed: () async {
          final resultat = await Navigator.push<bool>(
            context,
            MaterialPageRoute(builder: (context) => const AjoutModulePage()),
          );

          if (!mounted) return;

          if (resultat == true) {
            setState(() {});
          }
        },

        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: DataService.modules.length,
        itemBuilder: (context, index) {
          final module = DataService.modules[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: Colors.indigo,
                size: 35,
              ),

              title: Text(module.nom),
              subtitle: Text('Module ${module.id}'),

              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  modifierModule(module);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
