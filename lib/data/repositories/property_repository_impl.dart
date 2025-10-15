import '../../domain/entities/property.dart';
import '../../domain/repositories/property_repository.dart';
import '../datasources/local_property_datasource.dart';
import '../datasources/favorites_datasource.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  final LocalPropertyDataSource _localDataSource;
  final FavoritesDataSource _favoritesDataSource;

  PropertyRepositoryImpl(this._localDataSource, this._favoritesDataSource);

  @override
  Future<List<Property>> getProperties({
    int page = 1,
    int limit = 10,
    String? searchQuery,
  }) async {
    final allProperties = await _localDataSource.getProperties();

    List<Property> filteredProperties = allProperties;

    if (searchQuery != null && searchQuery.isNotEmpty) {
      filteredProperties = allProperties.where((property) {
        return property.title.toLowerCase().contains(
              searchQuery.toLowerCase(),
            ) ||
            property.city.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    final startIndex = (page - 1) * limit;
    final endIndex = startIndex + limit;

    if (startIndex >= filteredProperties.length) {
      return [];
    }

    return filteredProperties.sublist(
      startIndex,
      endIndex > filteredProperties.length
          ? filteredProperties.length
          : endIndex,
    );
  }

  @override
  Future<int> getPropertiesCount({String? searchQuery}) async {
    final allProperties = await _localDataSource.getProperties();
    if (searchQuery == null || searchQuery.isEmpty) {
      return allProperties.length;
    }
    return allProperties
        .where(
          (p) =>
              p.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
              p.city.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .length;
  }

  @override
  Future<Property?> getPropertyById(int id) async {
    final properties = await _localDataSource.getProperties();
    try {
      return properties.firstWhere((property) => property.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<int>> getFavoritePropertyIds() async {
    return await _favoritesDataSource.getFavoriteIds();
  }

  @override
  Future<void> addToFavorites(int propertyId) async {
    await _favoritesDataSource.addToFavorites(propertyId);
  }

  @override
  Future<void> removeFromFavorites(int propertyId) async {
    await _favoritesDataSource.removeFromFavorites(propertyId);
  }

  @override
  Future<bool> isFavorite(int propertyId) async {
    return await _favoritesDataSource.isFavorite(propertyId);
  }
}
