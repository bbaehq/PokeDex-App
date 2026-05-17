import 'package:flutter/material.dart';

class Pokemon {
  final int id;
  final String name;
  final List<String> type;
  final Map<String, dynamic> stats;
  final String ability;
  final List<String> weakness;
  final String evolution;
  final String description;
  final List<String> role;
  final List<String> partners;
  final String imageUrl;

  Pokemon({
    required this.id,
    required this.name,
    required this.type,
    required this.stats,
    required this.ability,
    required this.weakness,
    required this.evolution,
    required this.description,
    required this.role,
    required this.partners,
    required this.imageUrl,
  });

  Color getTypeColor() {
    switch (type[0].toLowerCase()) {
      case 'grass': return Colors.greenAccent.shade700;
      case 'fire': return Colors.orangeAccent.shade700;
      case 'water': return Colors.blueAccent.shade400;
      case 'electric': return Colors.amber.shade600;
      case 'ghost': return Colors.purpleAccent.shade400;
      case 'dragon': return Colors.indigoAccent.shade400;
      case 'normal': return Colors.grey.shade500;
      case 'fighting': return Colors.deepOrange.shade600;
      case 'psychic': return Colors.pinkAccent.shade400;
      case 'rock': return Colors.brown.shade400;
      default: return Colors.teal;
    }
  }
}   