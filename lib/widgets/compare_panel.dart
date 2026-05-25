import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pokemon_provider.dart';
import '../models/pokemon_model.dart';

class ComparePanel extends StatelessWidget {
  const ComparePanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PokemonProvider>(context);
    
    // Sekarang panel cuma hilang murni kalau compare mode mati & list kosong
    if (!provider.isCompareMode && provider.compareList.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
      decoration: BoxDecoration(
        color: const Color(0xFF16191E),
        border: const Border(top: BorderSide(color: Color(0xFF222630), width: 2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Compare Pokémon (${provider.compareList.length}/2)', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Colors.white)),
              TextButton(
                onPressed: () => provider.clearCompare(),
                child: const Text('Clear All', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w900, fontSize: 13)),
              ),
            ],
          ),
          if (provider.compareList.length == 2) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                _buildCharHead(provider.compareList[0]),
                const Expanded(child: Center(child: Text('VS', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.w900, fontSize: 16)))),
                _buildCharHead(provider.compareList[1], isRight: true),
              ],
            ),
            const SizedBox(height: 20),
            _buildCompareRow('HP', provider.compareList[0].hp, provider.compareList[1].hp),
            _buildCompareRow('Attack', provider.compareList[0].atk, provider.compareList[1].atk),
            _buildCompareRow('Defense', provider.compareList[0].def, provider.compareList[1].def),
            _buildCompareRow('Sp. Attack', provider.compareList[0].spAtk, provider.compareList[1].spAtk),
            _buildCompareRow('Sp. Defense', provider.compareList[0].spDef, provider.compareList[1].spDef),
            _buildCompareRow('Speed', provider.compareList[0].speed, provider.compareList[1].speed),
          ] else
            // State kalau pilihannya 0 atau 1
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                provider.compareList.isEmpty 
                  ? 'Select 2 Pokémon to start comparing.' 
                  : 'Select 1 more Pokémon to start comparing.', 
                style: TextStyle(color: Colors.grey.shade400, fontSize: 14, fontWeight: FontWeight.w600)
              ),
            )
        ],
      ),
    );
  }

  Widget _buildCharHead(Pokemon p, {bool isRight = false}) {
    List<Widget> content = [
      Container(
        width: 60, height: 40,
        decoration: BoxDecoration(color: const Color(0xFF222630), borderRadius: BorderRadius.circular(8), image: DecorationImage(image: AssetImage(p.imagePath), fit: BoxFit.cover)),
      ),
      const SizedBox(width: 12),
      Column(
        crossAxisAlignment: isRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(p.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: Colors.white)),
          Text(p.types.first, style: TextStyle(color: Colors.grey.shade400, fontSize: 11, fontWeight: FontWeight.w800)),
        ],
      ),
    ];
    return Expanded(flex: 2, child: Row(mainAxisAlignment: isRight ? MainAxisAlignment.end : MainAxisAlignment.start, children: isRight ? content.reversed.toList() : content));
  }

  Widget _buildCompareRow(String label, int val1, int val2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(child: _buildBar(val1, isRight: true, isWinner: val1 >= val2)),
          SizedBox(width: 35, child: Text(val1.toString(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.white))),
          SizedBox(width: 85, child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade400, fontSize: 11, fontWeight: FontWeight.w800))),
          SizedBox(width: 35, child: Text(val2.toString(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.white))),
          Expanded(child: _buildBar(val2, isRight: false, isWinner: val2 >= val1)),
        ],
      ),
    );
  }

  Widget _buildBar(int val, {required bool isRight, required bool isWinner}) {
    return Align(
      alignment: isRight ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        height: 6, width: (val / 160) * 150, 
        decoration: BoxDecoration(
          color: isWinner ? Colors.blueAccent : const Color(0xFF2A2F3D),
          borderRadius: BorderRadius.circular(4)
        ),
      ),
    );
  }
}