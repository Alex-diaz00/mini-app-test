import 'package:equatable/equatable.dart';
import '../../../domain/entities/property.dart';

enum PropertyListStatus { initial, loading, success, failure, loadingMore }

class PropertyListState extends Equatable {
  final PropertyListStatus status;
  final List<Property> properties;
  final String? searchQuery;
  final bool hasReachedMax;
  final String? errorMessage;
  final int currentPage;
  final int totalCount;

  const PropertyListState({
    this.status = PropertyListStatus.initial,
    this.properties = const [],
    this.searchQuery,
    this.hasReachedMax = false,
    this.errorMessage,
    this.currentPage = 1,
    this.totalCount = 0,
  });

  PropertyListState copyWith({
    PropertyListStatus? status,
    List<Property>? properties,
    String? searchQuery,
    bool? hasReachedMax,
    String? errorMessage,
    int? currentPage,
    int? totalCount,
  }) {
    return PropertyListState(
      status: status ?? this.status,
      properties: properties ?? this.properties,
      searchQuery: searchQuery ?? this.searchQuery,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      currentPage: currentPage ?? this.currentPage,
      totalCount: totalCount ?? this.totalCount,
    );
  }

  @override
  List<Object?> get props => [
    status,
    properties,
    searchQuery,
    hasReachedMax,
    errorMessage,
    currentPage,
    totalCount,
  ];
}
