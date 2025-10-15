import 'package:equatable/equatable.dart';

class Property extends Equatable {
  final int id;
  final String title;
  final String city;
  final double price;
  final String image;
  final String description;

  const Property({
    required this.id,
    required this.title,
    required this.city,
    required this.price,
    required this.image,
    required this.description,
  });

  @override
  List<Object?> get props => [id, title, city, price, image, description];
}
