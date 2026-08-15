import 'dart:math';

import '../models/diffusion.dart';
import '../models/emission.dart';

class EmissionController {
  final List<Emission> _emissions = [];

  final Random _random = Random();

  /// Construit les données fictives de l'application.
  void loadEmissions() {
    _emissions.clear();

    _emissions.addAll([
      Emission(
        id: 1,
        nom: 'Documentaires',
        chaine: 'Radio 4',
        image: 'assets/images/documentaires.jpg',
        diffusions: _generateDiffusions(),
      ),
      Emission(
        id: 2,
        nom: 'Tendances Mode',
        chaine: 'Radio 3',
        image: 'assets/images/mode.jpg',
        diffusions: _generateDiffusions(),
      ),
      Emission(
        id: 3,
        nom: 'Enquêtes Criminelles',
        chaine: 'Radio 2',
        image: 'assets/images/enquetes.jpg',
        diffusions: _generateDiffusions(),
      ),
      Emission(
        id: 4,
        nom: 'Match de Foot',
        chaine: 'Radio 5',
        image: 'assets/images/football.jpg',
        diffusions: _generateDiffusions(),
      ),
      Emission(
        id: 5,
        nom: 'Streaming Music',
        chaine: 'Radio 1',
        image: 'assets/images/music.jpg',
        diffusions: _generateDiffusions(),
      ),
      Emission(
        id: 6,
        nom: 'Que des news',
        chaine: 'Radio 4',
        image: 'assets/images/news.jpg',
        diffusions: _generateDiffusions(),
      ),
    ]);
  }

  /// Retourne la liste des émissions disponibles.
  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  /// Retourne l'émission sélectionnée.
  ///
  /// La navigation sera réalisée par la View.
  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  /// Génère plusieurs diffusions fictives pour une émission.
  List<Diffusion> _generateDiffusions() {
    return List.generate(
      5,
      (_) {
        final now = DateTime.now();

        final date = DateTime(
          now.year,
          1 + _random.nextInt(12),
          1 + _random.nextInt(28),
        );

        final duree = Duration(
          minutes: 20 + _random.nextInt(101),
        );

        return Diffusion(
          date: date,
          duree: duree,
        );
      },
    );
  }
}