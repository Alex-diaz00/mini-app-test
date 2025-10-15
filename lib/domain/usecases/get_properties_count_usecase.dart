import '../repositories/property_repository.dart';

class GetPropertiesCountUseCase {
  final PropertyRepository _repository;
  GetPropertiesCountUseCase(this._repository);

  Future<int> call({String? searchQuery}) async {
    return _repository.getPropertiesCount(searchQuery: searchQuery);
  }
}
