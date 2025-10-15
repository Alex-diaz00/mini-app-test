import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_properties_usecase.dart';
import '../../../domain/usecases/get_properties_count_usecase.dart';
import 'property_list_event.dart';
import 'property_list_state.dart';

class PropertyListBloc extends Bloc<PropertyListEvent, PropertyListState> {
  final GetPropertiesUseCase _getPropertiesUseCase;
  final GetPropertiesCountUseCase _getPropertiesCountUseCase;
  static const int _itemsPerPage = 10;

  PropertyListBloc(this._getPropertiesUseCase, this._getPropertiesCountUseCase)
    : super(const PropertyListState()) {
    on<LoadProperties>(_onLoadProperties);
    on<LoadMoreProperties>(_onLoadMoreProperties);
    on<SearchProperties>(_onSearchProperties);
    on<ClearSearch>(_onClearSearch);
    on<GoToPage>(_onGoToPage);
  }

  Future<void> _onLoadProperties(
    LoadProperties event,
    Emitter<PropertyListState> emit,
  ) async {
    emit(state.copyWith(status: PropertyListStatus.loading, currentPage: 1));

    try {
      final total = await _getPropertiesCountUseCase(
        searchQuery: state.searchQuery,
      );
      final properties = await _getPropertiesUseCase(
        page: 1,
        limit: _itemsPerPage,
        searchQuery: state.searchQuery,
      );

      await Future.delayed(const Duration(seconds: 2));

      emit(
        state.copyWith(
          status: PropertyListStatus.success,
          properties: properties,
          hasReachedMax: properties.length < _itemsPerPage,
          currentPage: 1,
          totalCount: total,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadMoreProperties(
    LoadMoreProperties event,
    Emitter<PropertyListState> emit,
  ) async {
    if (state.hasReachedMax || state.status == PropertyListStatus.loadingMore) {
      return;
    }

    emit(state.copyWith(status: PropertyListStatus.loadingMore));

    try {
      final nextPage = state.currentPage + 1;
      final newProperties = await _getPropertiesUseCase(
        page: nextPage,
        limit: _itemsPerPage,
        searchQuery: state.searchQuery,
      );

      emit(
        state.copyWith(
          status: PropertyListStatus.success,
          properties: [...state.properties, ...newProperties],
          hasReachedMax: newProperties.length < _itemsPerPage,
          currentPage: nextPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onSearchProperties(
    SearchProperties event,
    Emitter<PropertyListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: PropertyListStatus.loading,
        searchQuery: event.query,
        currentPage: 1,
      ),
    );

    try {
      final total = await _getPropertiesCountUseCase(searchQuery: event.query);
      final properties = await _getPropertiesUseCase(
        page: 1,
        limit: _itemsPerPage,
        searchQuery: event.query,
      );

      emit(
        state.copyWith(
          status: PropertyListStatus.success,
          properties: properties,
          hasReachedMax: properties.length < _itemsPerPage,
          currentPage: 1,
          totalCount: total,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onClearSearch(
    ClearSearch event,
    Emitter<PropertyListState> emit,
  ) async {
    emit(
      state.copyWith(
        status: PropertyListStatus.loading,
        searchQuery: null,
        currentPage: 1,
      ),
    );

    try {
      final total = await _getPropertiesCountUseCase();
      final properties = await _getPropertiesUseCase(
        page: 1,
        limit: _itemsPerPage,
      );

      emit(
        state.copyWith(
          status: PropertyListStatus.success,
          properties: properties,
          hasReachedMax: properties.length < _itemsPerPage,
          currentPage: 1,
          totalCount: total,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onGoToPage(
    GoToPage event,
    Emitter<PropertyListState> emit,
  ) async {
    emit(state.copyWith(status: PropertyListStatus.loading));

    try {
      final properties = await _getPropertiesUseCase(
        page: event.page,
        limit: _itemsPerPage,
        searchQuery: state.searchQuery,
      );

      emit(
        state.copyWith(
          status: PropertyListStatus.success,
          properties: properties,
          hasReachedMax: properties.length < _itemsPerPage,
          currentPage: event.page,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PropertyListStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
