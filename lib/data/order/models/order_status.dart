import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_status_entity.dart';

class OrderStatusModel {
  final String title;
  final bool done;
  final Timestamp createdDate;

  OrderStatusModel({
    required this.title,
    required this.done,
    required this.createdDate,
  });

  factory OrderStatusModel.fromMap(Map<String, dynamic> map) {
    return OrderStatusModel(
      title: map['title'] as String,
      done: map['done'] as bool,
      createdDate: map['createdDate'] as Timestamp,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'done': done, 'createdDate': createdDate};
  }
}

extension OrderStatusModelExtention on OrderStatusModel {
  OrderStatusEntity toEntity() {
    return OrderStatusEntity(
      title: title,
      done: done,
      createdDate: createdDate,
    );
  }
}

extension OrderStatusEntityExtention on OrderStatusEntity {
  OrderStatusModel toModel() {
    return OrderStatusModel(title: title, done: done, createdDate: createdDate);
  }
}
