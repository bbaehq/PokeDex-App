import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;
  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      appBar: AppBar(
        title: Text(pokemon.name),
        backgroundColor: pokemon.getTypeColor().withOpacity(0.5),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [pokemon.getTypeColor().withOpacity(0.5), const Color(0xff121212)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
              ),
              child: Center(
                child: Hero(
                  tag: 'pokemon-pic-${pokemon.id}',
                  child: Image.network(pokemon.imageUrl, height: 200),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("🧠 Deskripsi"),
                  _buildContentCard(Text(pokemon.description, style: const TextStyle(color: Colors.white, height: 1.4))),
                  
                  _buildSectionTitle("📊 Base Stats"),
                  _buildContentCard(Column(
                    children: pokemon.stats.entries.map((entry) {
                      double percentage = (entry.value is int ? entry.value : 50) / 160; 
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            SizedBox(width: 80, child: Text(entry.key, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                            Text(entry.value.toString(), style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: LinearProgressIndicator(
                                value: percentage > 1.0 ? 1.0 : percentage,
                                backgroundColor: Colors.grey.shade800,
                                color: pokemon.getTypeColor(),
                                minHeight: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  )),

                  _buildSectionTitle("⚔️ Role"),
                  _buildContentCard(Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: pokemon.role.map((r) => Text("• $r", style: const TextStyle(color: Colors.white, height: 1.4))).toList(),
                  )),

                  _buildSectionTitle("⚙️ Info Teknis"),
                  _buildContentCard(Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInlineInfo("Ability:", pokemon.ability),
                      _buildInlineInfo("Evolusi:", pokemon.evolution),
                      const SizedBox(height: 8),
                      const Text("Kelemahan:", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: pokemon.weakness.map((w) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: Colors.red.shade900.withOpacity(0.6), borderRadius: BorderRadius.circular(10)),
                          child: Text(w, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        )).toList(),
                      )
                    ],
                  )),

                  _buildSectionTitle("🤝 Partner Cocok"),
                  _buildContentCard(Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: pokemon.partners.map((p) => Chip(
                      backgroundColor: const Color(0xff2a2a2a),
                      avatar: const Icon(Icons.bolt, color: Colors.amber, size: 18),
                      label: Text(p, style: const TextStyle(color: Colors.white)),
                    )).toList(),
                  )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8, left: 4),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber)),
    );
  }

  Widget _buildContentCard(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1e1e1e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: child,
    );
  }

  Widget _buildInlineInfo(String label, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text("$label ", style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          Text(val, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}