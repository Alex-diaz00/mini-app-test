import '../repositories/property_repository.dart';

class ToggleFavoriteUseCase {
  final PropertyRepository _repository;

  ToggleFavoriteUseCase(this._repository);

  Future<bool> call(int propertyId) async {
    final isFavorite = await _repository.isFavorite(propertyId);

    if (isFavorite) {
      await _repository.removeFromFavorites(propertyId);
      return false;
    } else {
      await _repository.addToFavorites(propertyId);
      return true;
    }
  }
}
