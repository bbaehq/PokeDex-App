import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pokemon_provider.dart';
import '../widgets/pokemon_card.dart';
import '../widgets/filter_bar.dart';
import '../widgets/compare_panel.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({Key? key}) : super(key: key);

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _animController;
  late Animation<Offset> _floatUp;
  late Animation<Offset> _floatDown;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    
    // Setup Animasi Melayang (Floating)
    _animController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _floatUp = Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.06)).animate(CurvedAnimation(parent: _animController, curve: Curves.easeInOut));
    _floatDown = Tween<Offset>(begin: Offset.zero, end: const Offset(0, 0.06)).animate(CurvedAnimation(parent: _animController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _animController.dispose();
    super.dispose();
  }

  // Fungsi buat scroll otomatis ke bawah ngelewatin hero section
  void _scrollToGrid() {
    _scrollController.animateTo(
      420.0, 
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PokemonProvider>(context);
    final displayList = provider.filteredPokemon;

    return Scaffold(
      backgroundColor: const Color(0xFF0F1115),
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController, // Controller ditaruh di sini
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    // --- TOP NAVBAR ---
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                      color: const Color(0xFF16191E),
                      child: Row(
                        children: [
                          const Icon(Icons.catching_pokemon, color: Colors.amber, size: 28),
                          const SizedBox(width: 8),
                          const Text('Pokédex', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
                          const SizedBox(width: 40),
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(color: const Color(0xFF222630), borderRadius: BorderRadius.circular(30)),
                              child: TextField(
                                onChanged: (v) => provider.setSearchQuery(v),
                                style: const TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  hintText: 'Search Pokémon...', hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                                  prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                                  border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 40),
                          Text('${displayList.length} Pokémon', style: TextStyle(fontSize: 13, color: Colors.grey.shade400, fontWeight: FontWeight.w800)),
                          const SizedBox(width: 8),
                          CircleAvatar(radius: 12, backgroundColor: Colors.red.shade400, child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900))),
                        ],
                      ),
                    ),

                    // --- HERO SECTION ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                      decoration: const BoxDecoration(
                        color: Color(0xFF16191E),
                        border: Border(bottom: BorderSide(color: Color(0xFF222630), width: 2))
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(color: Colors.amber.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.bolt, size: 14, color: Colors.amber),
                                    const SizedBox(width: 4),
                                    Text('Interactive Pokédex', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.amber.shade400)),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              RichText(
                                text: const TextSpan(
                                  style: TextStyle(fontSize: 52, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1, fontFamily: 'Poppins'),
                                  children: [
                                    TextSpan(text: 'Discover Your\n'),
                                    TextSpan(text: 'Favorite Pokémon', style: TextStyle(color: Colors.amber)),
                                  ]
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Search, filter, and compare Pokémon easily in one\ninteractive Pokédex.',
                                style: TextStyle(color: Colors.grey.shade400, fontSize: 16, height: 1.5, fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 30),
                              Row(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: _scrollToGrid, // Tombol Explore ditekan -> scroll turun
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.amber, foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      elevation: 0,
                                    ),
                                    icon: const Icon(Icons.search, size: 18, fontWeight: FontWeight.w900),
                                    label: const Text('Explore Pokémon', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                                  ),
                                  const SizedBox(width: 16),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      provider.startCompareMode(); // Buka panel compare 0/2
                                      _scrollToGrid(); // Scroll turun
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      side: const BorderSide(color: Color(0xFF3A3F4B)),
                                    ),
                                    icon: const Icon(Icons.compare_arrows, size: 18),
                                    label: const Text('Compare Pokémon', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                                  ),
                                ],
                              )
                            ],
                          ),
                          // GAMBAR DI GESER KETENGAH & DIBIKIN MELAYANG
                          Positioned(
                            right: 90, top: -20, // Posisi digeser ke tengah
                            child: SlideTransition(
                              position: _floatUp,
                              child: Opacity(opacity: 0.9, child: Image.asset('assets/charizard.png', width: 140, errorBuilder: (c,e,s) => const SizedBox())),
                            )
                          ),
                          Positioned(
                            right: 280, bottom: -10, // Posisi digeser ke tengah
                            child: SlideTransition(
                              position: _floatDown, // Yang ini melayang ke bawah biar selang-seling
                              child: Opacity(opacity: 0.9, child: Image.asset('assets/pikachu.png', width: 100, errorBuilder: (c,e,s) => const SizedBox())),
                            )
                          ),
                          Positioned(
                            right: 30, bottom: -40, // Posisi digeser ke tengah
                            child: SlideTransition(
                              position: _floatUp,
                              child: Opacity(opacity: 0.9, child: Image.asset('assets/gengar.png', width: 130, errorBuilder: (c,e,s) => const SizedBox())),
                            )
                          ),
                        ],
                      ),
                    ),

                    // --- FILTER BAR ---
                    const Padding(
                      padding: EdgeInsets.fromLTRB(40, 24, 40, 24),
                      child: FilterBar(),
                    ),
                  ],
                ),
              ),

              // --- GRID POKEMON ---
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 280,
                    childAspectRatio: 0.70,
                    crossAxisSpacing: 24, mainAxisSpacing: 24,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => PokemonCard(pokemon: displayList[i]),
                    childCount: displayList.length,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 150)),
            ],
          ),
          const Positioned(bottom: 0, left: 0, right: 0, child: ComparePanel()),
        ],
      ),
    );
  }
}