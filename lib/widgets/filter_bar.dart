import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pokemon_provider.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PokemonProvider>(context);

    return Row(
      children: [
        _buildChipDrop(context, 'Type', provider.selectedType, ['Grass', 'Fire', 'Water', 'Electric', 'Ghost', 'Dragon', 'Normal'], (v) => provider.setType(v)),
        const SizedBox(width: 12),
        _buildChipDrop(context, 'Role', provider.selectedRole, ['Support', 'Sweeper', 'Tank', 'Utility', 'Attacker'], (v) => provider.setRole(v)),
        const SizedBox(width: 12),
        _buildChipDrop(context, 'Speed', provider.selectedSpeed, ['Fast (90+)', 'Medium (60-90)', 'Slow (<60)'], (v) => provider.setSpeed(v)),
        const SizedBox(width: 12),
        _buildChipDrop(context, 'Weight', provider.selectedWeight, ['Light (<30kg)', 'Medium (30-100kg)', 'Heavy (100kg+)'], (v) => provider.setWeight(v)),
        const SizedBox(width: 12),
        
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(20)),
          child: const Text('Name A-Z ∨', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 12),

        GestureDetector(
          onTap: () => provider.toggleFavoritesOnly(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: provider.showFavoritesOnly ? Colors.red.shade400 : const Color(0xFF16191E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: provider.showFavoritesOnly ? Colors.transparent : const Color(0xFF2A2F3D)),
            ),
            child: Row(
              children: [
                Icon(Icons.favorite, size: 14, color: provider.showFavoritesOnly ? Colors.white : Colors.red.shade400),
                const SizedBox(width: 6),
                const Text('Favorites', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ),

        const Spacer(),
        TextButton(
          onPressed: () => provider.clearAllFilters(),
          child: const Text('✕ Clear All', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w800)),
        )
      ],
    );
  }

  Widget _buildChipDrop(BuildContext context, String label, String? selected, List<String> items, Function(String?) onChanged) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF16191E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2A2F3D)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          dropdownColor: const Color(0xFF16191E),
          icon: const Padding(padding: EdgeInsets.only(left: 8), child: Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey)),
          // Nah ini ketebalan fontnya diturunin jadi w500 biar ga nge-block:
          hint: Text(label, style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w500)),
          style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w500),
          items: [
            DropdownMenuItem<String>(value: null, child: Text('All $label', style: const TextStyle(color: Colors.white))),
            ...items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.white)))),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}