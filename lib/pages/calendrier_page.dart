import 'package:flutter/material.dart';

import '../services/data_service.dart';
import '../models/travail.dart';

class CalendrierPage extends StatelessWidget {
  const CalendrierPage({super.key});
  String statut(Travail travail) {
    final maintenant = DateTime.now();

    final aujourdhui = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day,
    );

    if (travail.termine) {
      return 'Terminé';
    }

    if (travail.dateLimite.isBefore(aujourdhui)) {
      return 'En retard';
    }

    return 'À venir';
  }

  Color couleurStatut(Travail travail) {
    if (statut(travail) == 'Terminé') {
      return Colors.green;
    }

    if (statut(travail) == 'En retard') {
      return Colors.red;
    }

    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final travaux = List<Travail>.from(DataService.travaux);

    travaux.sort((a, b) => a.dateLimite.compareTo(b.dateLimite));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendrier des travaux'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: travaux.isEmpty
          ? const Center(child: Text('Aucune date prévue'))
          : ListView.builder(
              itemCount: travaux.length,

              itemBuilder: (context, index) {
                final travail = travaux[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: Container(
                      width: 65,
                      padding: const EdgeInsets.all(5),

                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${travail.dateLimite.day}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            '${travail.dateLimite.month}/'
                            '${travail.dateLimite.year}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    title: Text(travail.titre),

                    subtitle: Text(
                      statut(travail),
                      style: TextStyle(
                        color: couleurStatut(travail),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    trailing: Icon(
                      Icons.calendar_month,
                      color: couleurStatut(travail),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
