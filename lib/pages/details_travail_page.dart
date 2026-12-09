import 'package:flutter/material.dart';

import '../models/travail.dart';
import '../services/data_service.dart';

class DetailsTravailPage extends StatefulWidget {
  final Travail travail;

  const DetailsTravailPage({super.key, required this.travail});

  @override
  State<DetailsTravailPage> createState() => _DetailsTravailPageState();
}

class _DetailsTravailPageState extends State<DetailsTravailPage> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController titreController;
  late TextEditingController descriptionController;

  late bool termine;
  late int moduleId;
  late DateTime dateLimite;

  @override
  void initState() {
    super.initState();

    titreController = TextEditingController(text: widget.travail.titre);

    descriptionController = TextEditingController(
      text: widget.travail.description,
    );

    termine = widget.travail.termine;
    moduleId = widget.travail.moduleId;
    dateLimite = widget.travail.dateLimite;
  }

  Future<void> choisirDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: dateLimite,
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

  Future<void> modifierTravail() async {
    if (!formKey.currentState!.validate()) return;

    widget.travail.titre = titreController.text.trim();
    widget.travail.description = descriptionController.text.trim();

    widget.travail.termine = termine;
    widget.travail.moduleId = moduleId;
    widget.travail.dateLimite = dateLimite;

    await DataService.sauvegarder();

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  Future<void> supprimerTravail() async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: const Text('Voulez-vous supprimer ce travail ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmation == true) {
      DataService.travaux.remove(widget.travail);

      await DataService.sauvegarder();

      if (!mounted) return;

      Navigator.pop(context, true);
    }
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
        title: const Text('Détails du travail'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            children: [
              TextFormField(
                controller: titreController,
                decoration: const InputDecoration(
                  labelText: 'Titre du travail',
                  border: OutlineInputBorder(),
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

              DropdownButton<int>(
                value: moduleId,
                isExpanded: true,
                items: DataService.modules.map((module) {
                  return DropdownMenuItem<int>(
                    value: module.id,
                    child: Text(module.nom),
                  );
                }).toList(),

                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      moduleId = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: choisirDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  '${dateLimite.day}/'
                  '${dateLimite.month}/'
                  '${dateLimite.year}',
                ),
              ),

              CheckboxListTile(
                title: const Text('Travail terminé'),
                value: termine,
                onChanged: (value) {
                  setState(() {
                    termine = value ?? false;
                  });
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: modifierTravail,
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),

              const SizedBox(height: 15),

              ElevatedButton.icon(
                onPressed: supprimerTravail,
                icon: const Icon(Icons.delete),
                label: const Text('Supprimer le travail'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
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
