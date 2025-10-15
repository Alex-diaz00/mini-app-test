import '../entities/property.dart';
import '../repositories/property_repository.dart';

class GetFavoritePropertiesUseCase {
  final PropertyRepository _repository;

  GetFavoritePropertiesUseCase(this._repository);

  Future<List<Property>> call() async {
    final favoriteIds = await _repository.getFavoritePropertyIds();
    final List<Property> favoriteProperties = [];

    for (final id in favoriteIds) {
      final property = await _repository.getPropertyById(id);
      if (property != null) {
        favoriteProperties.add(property);
      }
    }

    return favoriteProperties;
  }
}
