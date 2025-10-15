import '../entities/property.dart';
import '../repositories/property_repository.dart';

class GetPropertiesUseCase {
  final PropertyRepository _repository;

  GetPropertiesUseCase(this._repository);

  Future<List<Property>> call({
    int page = 1,
    int limit = 10,
    String? searchQuery,
  }) async {
    return await _repository.getProperties(
      page: page,
      limit: limit,
      searchQuery: searchQuery,
    );
  }
}
