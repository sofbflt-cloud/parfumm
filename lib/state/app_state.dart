import 'package:flutter/foundation.dart';

import '../models/perfume.dart';

class AppState extends ChangeNotifier {
  final Set<String> _compareIds = <String>{};
  List<Recommendation> _recommendations = const [];
  String _selectedFamily = 'woody';

  Set<String> get compareIds => Set.unmodifiable(_compareIds);
  List<Recommendation> get recommendations =>
      List.unmodifiable(_recommendations);
  String get selectedFamily => _selectedFamily;

  bool isCompared(String id) => _compareIds.contains(id);

  /// Returns false if the three-fragrance comparison is already full.
  bool toggleCompare(String id) {
    if (_compareIds.contains(id)) {
      _compareIds.remove(id);
      notifyListeners();
      return true;
    }
    if (_compareIds.length >= 3) return false;
    _compareIds.add(id);
    notifyListeners();
    return true;
  }

  void removeCompare(String id) {
    if (_compareIds.remove(id)) notifyListeners();
  }

  void clearCompare() {
    if (_compareIds.isEmpty) return;
    _compareIds.clear();
    notifyListeners();
  }

  void setRecommendations(List<Recommendation> value) {
    _recommendations = List.unmodifiable(value);
    notifyListeners();
  }

  void selectFamily(String id) {
    if (_selectedFamily == id) return;
    _selectedFamily = id;
    notifyListeners();
  }
}
