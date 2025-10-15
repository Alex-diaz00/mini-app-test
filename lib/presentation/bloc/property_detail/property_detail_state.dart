import 'package:equatable/equatable.dart';
import '../../../domain/entities/property.dart';

enum PropertyDetailStatus { initial, loading, success, failure }

class PropertyDetailState extends Equatable {
  final PropertyDetailStatus status;
  final Property? property;
  final bool isFavorite;
  final String? errorMessage;

  const PropertyDetailState({
    this.status = PropertyDetailStatus.initial,
    this.property,
    this.isFavorite = false,
    this.errorMessage,
  });

  PropertyDetailState copyWith({
    PropertyDetailStatus? status,
    Property? property,
    bool? isFavorite,
    String? errorMessage,
  }) {
    return PropertyDetailState(
      status: status ?? this.status,
      property: property ?? this.property,
      isFavorite: isFavorite ?? this.isFavorite,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, property, isFavorite, errorMessage];
}
