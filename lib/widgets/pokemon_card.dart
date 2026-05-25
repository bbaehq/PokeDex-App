import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pokemon_model.dart';
import '../providers/pokemon_provider.dart';
import 'pokemon_detail_dialog.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  const PokemonCard({Key? key, required this.pokemon}) : super(key: key);

  Color _getRoleColor(String role) {
    if (role == 'Attacker') return Colors.redAccent;
    if (role == 'Tank') return Colors.blueAccent;
    if (role == 'Support') return Colors.greenAccent;
    if (role == 'Utility') return Colors.purpleAccent;
    return Colors.orangeAccent;
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'fire': return Colors.red.shade300;
      case 'water': return Colors.blue.shade300;
      case 'grass': return Colors.green.shade300;
      case 'electric': return Colors.amber.shade400;
      case 'poison': return Colors.purple.shade300;
      case 'psychic': return Colors.pinkAccent.shade100;
      case 'dragon': return Colors.deepPurpleAccent.shade100;
      default: return Colors.grey.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PokemonProvider>(context);
    final isFav = provider.favorites.contains(pokemon);
    final isCompared = provider.compareList.contains(pokemon);

    return GestureDetector(
      onTap: () => showDialog(context: context, builder: (context) => PokemonDetailDialog(pokemon: pokemon)),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF16191E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF222630), width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
        ),
        child: Column(
          children: [
            // Image Cover
            Expanded(
              flex: 4,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF222630), 
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
                      image: DecorationImage(image: AssetImage(pokemon.imagePath), fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 10, right: 10,
                    child: GestureDetector(
                      onTap: () => provider.toggleFavorite(pokemon),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: Color(0xFF16191E), shape: BoxShape.circle),
                        child: Icon(isFav ? Icons.favorite : Icons.favorite_border, size: 16, color: Colors.redAccent),
                      ),
                    ),
                  )
                ],
              ),
            ),
            // Data Content
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(pokemon.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.white), overflow: TextOverflow.ellipsis)),
                        Text(pokemon.role, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: _getRoleColor(pokemon.role))),
                      ],
                    ),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: pokemon.types.map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: _getTypeColor(t).withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                        child: Text(t, style: TextStyle(color: _getTypeColor(t), fontSize: 10, fontWeight: FontWeight.w900)),
                      )).toList(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStat(pokemon.hp.toString(), 'HP'),
                        _buildStat(pokemon.atk.toString(), 'ATK'),
                        _buildStat(pokemon.speed.toString(), 'SPD'),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => provider.toggleCompare(pokemon),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isCompared ? Colors.blue.withOpacity(0.15) : const Color(0xFF222630),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.compare_arrows, size: 14, color: isCompared ? Colors.blue : Colors.grey),
                            const SizedBox(width: 6),
                            Text('Compare', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: isCompared ? Colors.blue : Colors.grey.shade400)),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Colors.white)),
        Text(label, style: TextStyle(color: Colors.grey.shade400, fontSize: 10, fontWeight: FontWeight.w800)),
      ],
    );
  }
}