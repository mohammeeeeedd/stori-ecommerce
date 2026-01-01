import 'package:flutter_ecommerce/domain/order/entity/shipping_address_entity.dart';

class ShippingAddressModel extends ShippingAddressEntity {
  ShippingAddressModel({
    super.name,
    super.phone,
    super.address,
    super.floor,
    super.city,
    super.email,
  });

  /// Convert Entity → Model
  factory ShippingAddressModel.fromEntity(ShippingAddressEntity entity) {
    return ShippingAddressModel(
      name: entity.name,
      phone: entity.phone,
      address: entity.address,
      floor: entity.floor,
      city: entity.city,
      email: entity.email,
    );
  }

  /// Convert Map/Firestore → Model
  factory ShippingAddressModel.fromMap(Map<String, dynamic> map) {
    return ShippingAddressModel(
      name: map['name']?.toString(),
      phone: map['phone']?.toString(),
      address: map['address']?.toString(),
      floor: map['floor']?.toString(),
      city: map['city']?.toString(),
      email: map['email']?.toString(),
    );
  }

  /// Convert Model → Map/Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'floor': floor,
      'city': city,
      'email': email,
    };
  }

  @override
  String toString() {
    return '$address $floor $city';
  }
}

extension ShippingAddressEntityX on ShippingAddressEntity {
  ShippingAddressModel toModel() {
    return ShippingAddressModel.fromEntity(this);
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'floor': floor,
      'city': city,
      'email': email,
    };
  }
}

extension ShippingAddressModelX on ShippingAddressModel {
  ShippingAddressEntity toEntity() {
    return ShippingAddressEntity(
      name: name,
      phone: phone,
      address: address,
      floor: floor,
      city: city,
      email: email,
    );
  }
}
