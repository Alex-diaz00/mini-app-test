import '../entities/property.dart';

abstract class PropertyRepository {
  Future<List<Property>> getProperties({
    int page = 1,
    int limit = 10,
    String? searchQuery,
  });

  Future<int> getPropertiesCount({String? searchQuery});

  Future<Property?> getPropertyById(int id);

  Future<List<int>> getFavoritePropertyIds();

  Future<void> addToFavorites(int propertyId);

  Future<void> removeFromFavorites(int propertyId);

  Future<bool> isFavorite(int propertyId);
}
