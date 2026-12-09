import 'package:flutter/material.dart';

import '../pages/accueil_page.dart';
import '../pages/modules_page.dart';
import '../pages/travaux_page.dart';
import '../pages/calendrier_page.dart';
import '../pages/statistiques_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int indexPage = 0;

  final List<Widget> pages = const [
    AccueilPage(),
    ModulesPage(),
    TravauxPage(),
    CalendrierPage(),
    StatistiquesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[indexPage],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        currentIndex: indexPage,

        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,

        onTap: (index) {
          setState(() {
            indexPage = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Modules',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Travaux',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendrier',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stats'),
        ],
      ),
    );
  }
}
