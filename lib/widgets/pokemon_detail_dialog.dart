import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';

class PokemonDetailDialog extends StatefulWidget {
  final Pokemon pokemon;
  const PokemonDetailDialog({Key? key, required this.pokemon}) : super(key: key);

  @override
  State<PokemonDetailDialog> createState() => _PokemonDetailDialogState();
}

class _PokemonDetailDialogState extends State<PokemonDetailDialog> {
  int _currentTab = 0; // 0 = Stats, 1 = Info, 2 = Evolution

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF16191E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24), 
        side: const BorderSide(color: Color(0xFF222630))
      ),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row (TETAP ASLI)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('#065', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                      Text(widget.pokemon.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, height: 1.2)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.pinkAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                        child: Text(widget.pokemon.types.first, style: const TextStyle(color: Colors.pinkAccent, fontSize: 10, fontWeight: FontWeight.w900)),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close, color: Colors.grey, size: 22)),
                      const SizedBox(height: 12),
                      const Icon(Icons.favorite_border, color: Colors.grey, size: 22),
                    ],
                  )
                ],
              ),
              
              // Image Box (TETAP ASLI)
              Center(
                child: Container(
                  height: 150,
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222630),
                    borderRadius: BorderRadius.circular(16), 
                    image: DecorationImage(image: AssetImage(widget.pokemon.imagePath), fit: BoxFit.cover)
                  ),
                ),
              ),

              // 3 Info Boxes (TETAP ASLI)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoBox('Weight', '${widget.pokemon.weight} kg', Icons.scale),
                  _infoBox('Height', '${widget.pokemon.height} m', Icons.height),
                  _infoBox('Role', widget.pokemon.role, Icons.star_border),
                ],
              ),
              const SizedBox(height: 24),

              // Tabs Button (DIUBAH JADI BISA DIKLIK)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTabBtn('Stats', 0),
                  _buildTabBtn('Info', 1),
                  _buildTabBtn('Evolution', 2),
                ],
              ),
              const SizedBox(height: 20),

              // DYNAMIC CONTENT (BERUBAH SESUAI TAB YG DIPILIH)
              if (_currentTab == 0) _buildStatsTab(),
              if (_currentTab == 1) _buildInfoTab(),
              if (_currentTab == 2) _buildEvolutionTab(),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET TAB BUTTON ---
  Widget _buildTabBtn(String title, int index) {
    bool isActive = _currentTab == index;
    return GestureDetector(
      onTap: () => setState(() => _currentTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.amber : Colors.transparent, 
          borderRadius: BorderRadius.circular(20)
        ),
        child: Text(
          title, 
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey, 
            fontWeight: FontWeight.w900, 
            fontSize: 12
          )
        ),
      ),
    );
  }

  // --- KONTEN 1: STATS (TETAP ASLI) ---
  Widget _buildStatsTab() {
    return Column(
      children: [
        _buildStatBar('HP', widget.pokemon.hp, Colors.greenAccent),
        _buildStatBar('ATK', widget.pokemon.atk, Colors.redAccent),
        _buildStatBar('DEF', widget.pokemon.def, Colors.blueAccent),
        _buildStatBar('SP.ATK', widget.pokemon.spAtk, Colors.purpleAccent),
        _buildStatBar('SP.DEF', widget.pokemon.spDef, Colors.indigoAccent),
        _buildStatBar('SPD', widget.pokemon.speed, Colors.amberAccent),
      ],
    );
  }

  // --- KONTEN 2: INFO ---
  Widget _buildInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Description', style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(widget.pokemon.description, style: const TextStyle(color: Colors.white70, fontSize: 11, height: 1.5)),
        const SizedBox(height: 16),
        
        Row(
          children: [
            const Text('Ability: ', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
            Text(widget.pokemon.ability, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900)),
          ],
        ),
        const SizedBox(height: 16),

        const Text('Weaknesses', style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: widget.pokemon.weaknesses.map((w) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
            child: Text(w, style: const TextStyle(color: Colors.redAccent, fontSize: 10, fontWeight: FontWeight.w900)),
          )).toList(),
        ),
        const SizedBox(height: 16),

        const Text('Best Partners', style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: widget.pokemon.partners.map((p) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
            child: Text(p, style: const TextStyle(color: Colors.blueAccent, fontSize: 10, fontWeight: FontWeight.w900)),
          )).toList(),
        ),
      ],
    );
  }

  // --- KONTEN 3: EVOLUTION ---
  Widget _buildEvolutionTab() {
    if (widget.pokemon.evolutionChain.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20.0),
        child: Center(child: Text('No evolution data', style: TextStyle(color: Colors.grey))),
      );
    }
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.pokemon.evolutionChain.map((evo) {
          int idx = widget.pokemon.evolutionChain.indexOf(evo);
          return Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 70, height: 70,
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(color: Color(0xFF222630), shape: BoxShape.circle),
                    child: ClipOval(
                      child: Image.asset(
                        evo['image']!, 
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.catching_pokemon, color: Colors.grey, size: 30),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(evo['name']!, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(evo['level']!, style: const TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.w900)),
                ],
              ),
              if (idx < widget.pokemon.evolutionChain.length - 1) 
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16), 
                  child: Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16)
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // --- HELPER WIDGETS (TETAP ASLI) ---
  Widget _infoBox(String title, String val, IconData icon) {
    return Container(
      width: 100, padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF222630), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(val, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildStatBar(String label, int val, Color color) {
    double progress = (val / 160).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(width: 55, child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white70))),
          SizedBox(width: 30, child: Text(val.toString(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.white))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(value: progress, color: color, backgroundColor: const Color(0xFF2A2F3D), minHeight: 6),
            ),
          )
        ],
      ),
    );
  }
}