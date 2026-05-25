import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';
import '../data/pokemon_data.dart';

class PokemonProvider extends ChangeNotifier {
  final List<Pokemon> _allPokemon = pokemonList;

  String _searchQuery = '';
  String? _selectedType;
  String? _selectedRole;
  String? _selectedSpeed;
  String? _selectedWeight; // Tambahan
  bool _showFavoritesOnly = false;

  final List<Pokemon> _favorites = [];
  final List<Pokemon> _compareList = [];
  bool _isCompareMode = false;

  List<Pokemon> get allPokemon => _allPokemon;
  List<Pokemon> get favorites => _favorites;
  List<Pokemon> get compareList => _compareList;
  
  String get searchQuery => _searchQuery;
  String? get selectedType => _selectedType;
  String? get selectedRole => _selectedRole;
  String? get selectedSpeed => _selectedSpeed;
  String? get selectedWeight => _selectedWeight; // Tambahan
  bool get showFavoritesOnly => _showFavoritesOnly;
  bool get isCompareMode => _isCompareMode || _compareList.isNotEmpty;

  List<Pokemon> get filteredPokemon {
    return _allPokemon.where((p) {
      if (_searchQuery.isNotEmpty && !p.name.toLowerCase().contains(_searchQuery.toLowerCase())) return false;
      if (_selectedType != null && !p.types.contains(_selectedType)) return false;
      if (_selectedRole != null && p.role != _selectedRole) return false;
      if (_showFavoritesOnly && !_favorites.contains(p)) return false;
      
      if (_selectedSpeed != null) {
        if (_selectedSpeed!.contains('Fast') && p.speed < 90) return false;
        if (_selectedSpeed!.contains('Medium') && (p.speed < 60 || p.speed > 90)) return false;
        if (_selectedSpeed!.contains('Slow') && p.speed >= 60) return false;
      }

      if (_selectedWeight != null) {
        if (_selectedWeight!.contains('Light') && p.weight >= 30) return false;
        if (_selectedWeight!.contains('Medium') && (p.weight < 30 || p.weight > 100)) return false;
        if (_selectedWeight!.contains('Heavy') && p.weight <= 100) return false;
      }

      return true;
    }).toList(); 
  }

  void setSearchQuery(String val) {
    _searchQuery = val;
    notifyListeners();
  }

  void setType(String? val) {
    _selectedType = val;
    notifyListeners();
  }

  void setRole(String? val) {
    _selectedRole = val;
    notifyListeners();
  }

  void setSpeed(String? val) {
    _selectedSpeed = val;
    notifyListeners();
  }

  void setWeight(String? val) {
    _selectedWeight = val;
    notifyListeners();
  }

  void toggleFavoritesOnly() {
    _showFavoritesOnly = !_showFavoritesOnly;
    notifyListeners();
  }

  void clearAllFilters() {
    _searchQuery = '';
    _selectedType = null;
    _selectedRole = null;
    _selectedSpeed = null;
    _selectedWeight = null;
    _showFavoritesOnly = false;
    notifyListeners();
  }

  void toggleFavorite(Pokemon p) {
    if (_favorites.contains(p)) {
      _favorites.remove(p);
    } else {
      _favorites.add(p);
    }
    notifyListeners();
  }

  void toggleCompare(Pokemon p) {
    if (_compareList.contains(p)) {
      _compareList.remove(p);
    } else {
      if (_compareList.length < 2) {
        _compareList.add(p);
        _isCompareMode = true;
      }
    }
    notifyListeners();
  }

  void startCompareMode() {
    _isCompareMode = true;
    notifyListeners();
  }

  void clearCompare() {
    _compareList.clear();
    _isCompareMode = false;
    notifyListeners();
  }
}