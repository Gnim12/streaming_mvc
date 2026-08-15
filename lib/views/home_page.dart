import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'widgets/grille_emissions.dart';

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({
    super.key,
    required this.controller,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();

    widget.controller.loadEmissions();
  }

  void _onEmissionSelected(Emission emission) {
    final selectedEmission =
        widget.controller.onEmissionSelected(emission);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          emission: selectedEmission,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final emissions = widget.controller.getEmissions();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text(
          'Vos émissions en streaming',
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: 'Recherche',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.list),
            tooltip: 'Liste',
          ),
        ],
      ),

      body: GrilleEmissions(
        emissions: emissions,
        onTap: _onEmissionSelected,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}