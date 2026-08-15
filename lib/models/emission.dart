import 'diffusion.dart';

class Emission {
  final int id;
  final String nom;
  final String chaine;
  final String image;
  final List<Diffusion> diffusions;

  const Emission({
    required this.id,
    required this.nom,
    required this.chaine,
    required this.image,
    required this.diffusions,
  });
}