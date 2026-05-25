class Pokemon {
  final String name;
  final List<String> types;
  final int hp;
  final int atk;
  final int def;
  final int spAtk;
  final int spDef;
  final int speed;
  final String ability;
  final List<String> weaknesses;
  final String description;
  final String role;
  final String imagePath;
  final double weight; // kg
  final double height; // m
  final List<String> partners;
  final List<Map<String, String>> evolutionChain; // TAMBAHAN BARU

  Pokemon({
    required this.name,
    required this.types,
    required this.hp,
    required this.atk,
    required this.def,
    required this.spAtk,
    required this.spDef,
    required this.speed,
    required this.ability,
    required this.weaknesses,
    required this.description,
    required this.role,
    required this.imagePath,
    required this.weight,
    required this.height,
    required this.partners,
    required this.evolutionChain, // TAMBAHAN BARU
  });
}