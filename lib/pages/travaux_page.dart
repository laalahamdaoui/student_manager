import 'details_travail_page.dart';
import 'ajout_travail_page.dart';

import 'package:flutter/material.dart';

import '../services/data_service.dart';

class TravauxPage extends StatefulWidget {
  const TravauxPage({super.key});

  @override
  State<TravauxPage> createState() => _TravauxPageState();
}

class _TravauxPageState extends State<TravauxPage> {
  String nomModule(int moduleId) {
    for (final module in DataService.modules) {
      if (module.id == moduleId) {
        return module.nom;
      }
    }
    return 'Module inconnu';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes travaux'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,

        onPressed: () async {
          final resultat = await Navigator.push<bool>(
            context,
            MaterialPageRoute(builder: (context) => const AjoutTravailPage()),
          );

          if (!mounted) return;

          if (resultat == true) {
            setState(() {});
          }
        },

        child: const Icon(Icons.add),
      ),
      body: DataService.travaux.isEmpty
          ? const Center(
              child: Text(
                'Aucun travail disponible',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: DataService.travaux.length,

              itemBuilder: (context, index) {
                final travail = DataService.travaux[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    onTap: () async {
                      final resultat = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailsTravailPage(travail: travail),
                        ),
                      );

                      if (!mounted) return;

                      if (resultat == true) {
                        setState(() {});
                      }
                    },
                    leading: Icon(
                      travail.termine ? Icons.check_circle : Icons.assignment,
                      color: travail.termine ? Colors.green : Colors.orange,
                      size: 35,
                    ),

                    title: Text(travail.titre),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(nomModule(travail.moduleId)),

                        Text(
                          'Date limite : '
                          '${travail.dateLimite.day}/'
                          '${travail.dateLimite.month}/'
                          '${travail.dateLimite.year}',
                        ),

                        Text(
                          travail.termine ? 'Terminé' : 'En attente',
                          style: TextStyle(
                            color: travail.termine
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),

                    trailing: const Icon(Icons.chevron_right),
                  ),
                );
              },
            ),
    );
  }
}
