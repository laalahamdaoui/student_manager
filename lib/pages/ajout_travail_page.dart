import 'package:flutter/material.dart';

import '../models/travail.dart';
import '../services/data_service.dart';

class AjoutTravailPage extends StatefulWidget {
  const AjoutTravailPage({super.key});

  @override
  State<AjoutTravailPage> createState() => _AjoutTravailPageState();
}

class _AjoutTravailPageState extends State<AjoutTravailPage> {
  final formKey = GlobalKey<FormState>();

  final titreController = TextEditingController();
  final descriptionController = TextEditingController();

  int? moduleId;
  DateTime? dateLimite;

  Future<void> choisirDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: dateLimite ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (!mounted) return;

    if (date != null) {
      setState(() {
        dateLimite = date;
      });
    }
  }

  Future<void> ajouterTravail() async {
    if (!formKey.currentState!.validate()) return;

    if (dateLimite == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez choisir une date limite')),
      );
      return;
    }

    int nouvelId = 1;

    for (final travail in DataService.travaux) {
      if (travail.id >= nouvelId) {
        nouvelId = travail.id + 1;
      }
    }

    final travail = Travail(
      id: nouvelId,
      titre: titreController.text.trim(),
      description: descriptionController.text.trim(),
      moduleId: moduleId!,
      dateLimite: dateLimite!,
    );

    DataService.travaux.add(travail);

await DataService.sauvegarder();

if (!mounted) return;

Navigator.pop(context, true);
  }

  @override
  void dispose() {
    titreController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un travail'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            children: [
              const Icon(Icons.assignment_add, size: 70, color: Colors.indigo),

              const SizedBox(height: 20),

              TextFormField(
                controller: titreController,
                decoration: const InputDecoration(
                  labelText: 'Titre du travail',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir un titre';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<int>(
                decoration: const InputDecoration(
                  labelText: 'Choisir un module',
                  border: OutlineInputBorder(),
                ),

                isExpanded: true,

                items: DataService.modules.map((module) {
                  return DropdownMenuItem<int>(
                    value: module.id,
                    child: Text(module.nom),
                  );
                }).toList(),

                onChanged: (value) {
                  setState(() {
                    moduleId = value;
                  });
                },

                validator: (value) {
                  if (value == null) {
                    return 'Veuillez choisir un module';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: choisirDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  dateLimite == null
                      ? 'Choisir la date limite'
                      : '${dateLimite!.day}/'
                            '${dateLimite!.month}/'
                            '${dateLimite!.year}',
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: ajouterTravail,
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer le travail'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
