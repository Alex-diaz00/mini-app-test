import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_property_by_id_usecase.dart';
import '../../../domain/usecases/toggle_favorite_usecase.dart';
import '../../../domain/repositories/property_repository.dart';
import 'property_detail_event.dart';
import 'property_detail_state.dart';

class PropertyDetailBloc
    extends Bloc<PropertyDetailEvent, PropertyDetailState> {
  final GetPropertyByIdUseCase _getPropertyByIdUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final PropertyRepository _propertyRepository;

  PropertyDetailBloc(
    this._getPropertyByIdUseCase,
    this._toggleFavoriteUseCase,
    this._propertyRepository,
  ) : super(const PropertyDetailState()) {
    on<LoadPropertyDetail>(_onLoadPropertyDetail);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadPropertyDetail(
    LoadPropertyDetail event,
    Emitter<PropertyDetailState> emit,
  ) async {
    emit(state.copyWith(status: PropertyDetailStatus.loading));

    try {
      final property = await _getPropertyByIdUseCase(event.propertyId);
      if (property == null) {
        emit(
          state.copyWith(
            status: PropertyDetailStatus.failure,
            errorMessage: 'Property not found',
          ),
        );
        return;
      }

      final isFavorite = await _propertyRepository.isFavorite(event.propertyId);

      emit(
        state.copyWith(
          status: PropertyDetailStatus.success,
          property: property,
          isFavorite: isFavorite,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<PropertyDetailState> emit,
  ) async {
    if (state.property == null) return;

    try {
      final newFavoriteStatus = await _toggleFavoriteUseCase(
        state.property!.id,
      );
      emit(state.copyWith(isFavorite: newFavoriteStatus));
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
