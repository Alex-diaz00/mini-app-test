import '../entities/property.dart';
import '../repositories/property_repository.dart';

class GetPropertyByIdUseCase {
  final PropertyRepository _repository;

  GetPropertyByIdUseCase(this._repository);

  Future<Property?> call(int id) async {
    return await _repository.getPropertyById(id);
  }
}
