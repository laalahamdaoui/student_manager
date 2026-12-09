import 'package:flutter/material.dart';
import '../services/data_service.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final total = DataService.travaux.length;

    final termines = DataService.travaux
        .where((travail) => travail.termine)
        .length;

    final attente = total - termines;

    final maintenant = DateTime.now();

    final aujourdhui = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day,
    );

    final retard = DataService.travaux.where((travail) {
      return !travail.termine &&
          travail.dateLimite.isBefore(aujourdhui);
    }).length;

    final double progression =
        total == 0 ? 0.0 : termines / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes statistiques'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Text(
              'Progression des travaux',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: 150,
              height: 150,

              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: progression,
                      strokeWidth: 12,
                      color: Colors.green,
                      backgroundColor: Colors.black12,
                    ),
                  ),

                  Text(
                    '${(progression * 100).toStringAsFixed(0)} %',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

                children: [
                  carte(
                    'Total',
                    total,
                    Icons.assignment,
                    Colors.indigo,
                  ),

                  carte(
                    'Terminés',
                    termines,
                    Icons.check_circle,
                    Colors.green,
                  ),

                  carte(
                    'En attente',
                    attente,
                    Icons.access_time,
                    Colors.orange,
                  ),

                  carte(
                    'En retard',
                    retard,
                    Icons.warning,
                    Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget carte(
    String titre,
    int nombre,
    IconData icone,
    Color couleur,
  ) {
    return Card(
      color: couleur,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icone,
            size: 35,
            color: Colors.white,
          ),

          Text(
            '$nombre',
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          Text(
            titre,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}