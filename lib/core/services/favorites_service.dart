import 'package:hive/hive.dart';

class FavoritesService {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  Future<void> init() async {
    if (!Hive.isBoxOpen('appBox')) {
      await Hive.openBox('appBox');
    }
  }

  Box get _appBox => Hive.box('appBox');

  List<String> getFavorites() => List<String>.from(
        _appBox.get('favorites', defaultValue: <String>[]),
      );

  Future<void> toggleFavorite(String destinationId) async {
    final favorites = getFavorites();
    if (favorites.contains(destinationId)) {
      favorites.remove(destinationId);
    } else {
      favorites.add(destinationId);
    }
    await _appBox.put('favorites', favorites);
  }

  bool isFavorite(String destinationId) => getFavorites().contains(destinationId);
}
