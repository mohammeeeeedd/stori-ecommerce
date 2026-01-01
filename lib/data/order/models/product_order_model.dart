import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';

class ProductOrderModel {
  final String id;
  final String productId;
  final String productImage;
  final String productTitle;
  final double productPrice;
  final String productSize;
  final String productColor;
  final int productQuantity;
  final double totalprice;
  final String createdDate;

  ProductOrderModel({
    required this.id,
    required this.productId,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.productSize,
    required this.productColor,
    required this.productQuantity,
    required this.totalprice,
    required this.createdDate,
  });

  factory ProductOrderModel.fromMap(Map<String, dynamic> map) {
    return ProductOrderModel(
      id: map['id']?.toString() ?? '',
      productId: map['productId']?.toString() ?? '',
      productImage: map['productImage']?.toString() ?? '',
      productTitle: map['productTitle']?.toString() ?? '',
      productPrice: (map['productPrice'] as num?)?.toDouble() ?? 0.0,
      productSize: map['productSize']?.toString() ?? '',
      productColor: map['productColor']?.toString() ?? '',
      productQuantity: (map['productQuantity'] as num?)?.toInt() ?? 0,
      totalprice: (map['totalprice'] as num?)?.toDouble() ?? 0.0,
      createdDate: map['createdDate']?.toString() ?? '',
    );
  }

  factory ProductOrderModel.fromEntity({required ProductOrderEntity entity}) {
    return ProductOrderModel(
      id: entity.id,
      productId: entity.productId,
      productImage: entity.productImage,
      productTitle: entity.productTitle,
      productPrice: entity.productPrice,
      productSize: entity.productSize,
      productColor: entity.productColor,
      productQuantity: entity.productQuantity,
      totalprice: entity.totalprice,
      createdDate: entity.createdDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productImage': productImage,
      'productTitle': productTitle,
      'productPrice': productPrice,
      'productSize': productSize,
      'productColor': productColor,
      'productQuantity': productQuantity,
      'totalprice': totalprice,
      'createdDate': createdDate,
    };
  }
}

// ---------------------------
// ✅ Model → Entity
// ---------------------------
extension ProductOrderModelX on ProductOrderModel {
  ProductOrderEntity toEntity() {
    return ProductOrderEntity(
      id: id,
      productId: productId,
      productImage: productImage,
      productTitle: productTitle,
      productPrice: productPrice,
      productSize: productSize,
      productColor: productColor,
      productQuantity: productQuantity,
      totalprice: totalprice,
      createdDate: createdDate,
    );
  }
}

// ---------------------------
// ✅ Entity → Model
// ---------------------------
extension ProductOrderEntityX on ProductOrderEntity {
  ProductOrderModel toModel() {
    return ProductOrderModel(
      id: id,
      productId: productId,
      productImage: productImage,
      productTitle: productTitle,
      productPrice: productPrice,
      productSize: productSize,
      productColor: productColor,
      productQuantity: productQuantity,
      totalprice: totalprice,
      createdDate: createdDate,
    );
  }
}
