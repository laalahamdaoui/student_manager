import 'package:flutter/material.dart';

import 'services/data_service.dart';
import 'widgets/menu_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DataService.charger();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Manager',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        fontFamily: 'Roboto',
      ),

      home: const MenuPage(),
    );
  }
}
