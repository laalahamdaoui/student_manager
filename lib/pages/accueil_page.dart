import 'package:flutter/material.dart';

import '../services/data_service.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    int nbModules = DataService.modules.length;
    int nbTravaux = DataService.travaux.length;

    int nbTermines = DataService.travaux
        .where((travail) => travail.termine)
        .length;

    int nbAttente = nbTravaux - nbTermines;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Manager'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bienvenue, étudiant ! 👋',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const Text('Organisez vos études et vos travaux.'),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: MediaQuery.sizeOf(context).width >= 800 ? 4 : 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.3,
                children: [
                  carte('Modules', nbModules, Icons.menu_book, Colors.blue),

                  carte('Travaux', nbTravaux, Icons.assignment, Colors.purple),

                  carte(
                    'Terminés',
                    nbTermines,
                    Icons.check_circle,
                    Colors.green,
                  ),

                  carte(
                    'En attente',
                    nbAttente,
                    Icons.access_time,
                    Colors.orange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget carte(String titre, int nombre, IconData icone, Color couleur) {
    return Card(
      color: couleur,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, size: 40, color: Colors.white),
          Text(
            '$nombre',
            style: const TextStyle(
              fontSize: 30,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            titre,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
