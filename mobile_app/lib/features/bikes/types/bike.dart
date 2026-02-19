import 'package:equatable/equatable.dart';
import '../../auth/types/user_model.dart';

class Bike extends Equatable {
  final String id;
  final String model;
  final String brand;
  final String imageUrl;
  final double pricePerHour;
  final double pricePerDay;
  final bool isAvailable;
  final String location;
  final String? description;
  final User? owner;

  const Bike({
    required this.id,
    required this.model,
    required this.brand,
    required this.imageUrl,
    required this.pricePerHour,
    required this.pricePerDay,
    required this.isAvailable,
    required this.location,
    this.description,
    this.owner,
  });

  factory Bike.fromJson(Map<String, dynamic> json) {
    return Bike(
      id: json['id'],
      model: json['model'],
      brand: json['brand'],
      imageUrl: json['imageUrl'],
      pricePerHour: double.parse(json['pricePerHour'].toString()),
      pricePerDay: double.parse(json['pricePerDay'].toString()),
      isAvailable: json['isAvailable'],
      location: json['location'],
      description: json['description'],
      owner: json['owner'] != null ? User.fromJson(json['owner']) : null,
    );
  }

  @override
  List<Object?> get props => [id, model, brand, isAvailable];
}
