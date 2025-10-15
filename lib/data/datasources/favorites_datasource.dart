import 'package:shared_preferences/shared_preferences.dart';

abstract class FavoritesDataSource {
  Future<List<int>> getFavoriteIds();
  Future<void> addToFavorites(int propertyId);
  Future<void> removeFromFavorites(int propertyId);
  Future<bool> isFavorite(int propertyId);
}

class FavoritesDataSourceImpl implements FavoritesDataSource {
  static const String _favoritesKey = 'favorite_properties';
  final SharedPreferences _prefs;

  FavoritesDataSourceImpl(this._prefs);

  @override
  Future<List<int>> getFavoriteIds() async {
    final favoritesJson = _prefs.getStringList(_favoritesKey) ?? [];
    return favoritesJson.map((id) => int.parse(id)).toList();
  }

  @override
  Future<void> addToFavorites(int propertyId) async {
    final favorites = await getFavoriteIds();
    if (!favorites.contains(propertyId)) {
      favorites.add(propertyId);
      await _prefs.setStringList(
        _favoritesKey,
        favorites.map((id) => id.toString()).toList(),
      );
    }
  }

  @override
  Future<void> removeFromFavorites(int propertyId) async {
    final favorites = await getFavoriteIds();
    favorites.remove(propertyId);
    await _prefs.setStringList(
      _favoritesKey,
      favorites.map((id) => id.toString()).toList(),
    );
  }

  @override
  Future<bool> isFavorite(int propertyId) async {
    final favorites = await getFavoriteIds();
    return favorites.contains(propertyId);
  }
}
