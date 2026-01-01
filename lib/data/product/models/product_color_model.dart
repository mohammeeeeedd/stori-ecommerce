// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_ecommerce/domain/product/Entities/product_color_entity.dart';

class ProductColorModel {
  final List<int> rgb;
  final String title;

  ProductColorModel({required this.rgb, required this.title});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'title': title, 'rgb': rgb};
  }

  factory ProductColorModel.fromMap(Map<String, dynamic> map) {
    return ProductColorModel(
      title: (map['title'] ?? '').toString(),

      rgb: List<int>.from(map['rgb'].map((e) => e)),
    );
  }
}

// ✅ تحويل الـ model إلى entity والعكس
extension ProductColorModelExtension on ProductColorModel {
  ProductColorEntity toEntity() => ProductColorEntity(rgb: rgb, title: title);
}

extension ProductColorEntityExtension on ProductColorEntity {
  ProductColorModel toModel() => ProductColorModel(rgb: rgb, title: title);
}
