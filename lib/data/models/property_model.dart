import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/property.dart';

part 'property_model.g.dart';

@JsonSerializable()
class PropertyModel extends Property {
  const PropertyModel({
    required super.id,
    required super.title,
    required super.city,
    required super.price,
    required super.image,
    required super.description,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) =>
      _$PropertyModelFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyModelToJson(this);

  factory PropertyModel.fromEntity(Property property) {
    return PropertyModel(
      id: property.id,
      title: property.title,
      city: property.city,
      price: property.price,
      image: property.image,
      description: property.description,
    );
  }
}
