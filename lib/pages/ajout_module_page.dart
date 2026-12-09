import 'package:flutter/material.dart';
import '../models/module.dart';
import '../services/data_service.dart';

class AjoutModulePage extends StatefulWidget {
  const AjoutModulePage({super.key});

  @override
  State<AjoutModulePage> createState() =>
      _AjoutModulePageState();
}

class _AjoutModulePageState extends State<AjoutModulePage> {
  final formKey = GlobalKey<FormState>();
  final nomController = TextEditingController();

  void ajouterModule() {
    if (formKey.currentState!.validate()) {
      int nouvelId = 1;

      for (final module in DataService.modules) {
        if (module.id >= nouvelId) {
          nouvelId = module.id + 1;
        }
      }

      final module = Module(
        id: nouvelId,
        nom: nomController.text.trim(),
      );

      DataService.modules.add(module);

      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un module'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            children: [
              const Icon(
                Icons.menu_book,
                size: 80,
                color: Colors.indigo,
              ),

              const SizedBox(height: 20),

              const Text(
                'Nouveau module',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextFormField(
                controller: nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom du module',
                  prefixIcon: Icon(Icons.book),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Veuillez saisir un nom';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: ajouterModule,
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(
                    double.infinity, 50,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}