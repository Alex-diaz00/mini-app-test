import 'package:equatable/equatable.dart';

abstract class PropertyDetailEvent extends Equatable {
  const PropertyDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadPropertyDetail extends PropertyDetailEvent {
  final int propertyId;

  const LoadPropertyDetail(this.propertyId);

  @override
  List<Object?> get props => [propertyId];
}

class ToggleFavorite extends PropertyDetailEvent {
  const ToggleFavorite();
}
