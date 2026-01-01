class ProductOrderEntity {
  final String productId;
  final String productImage;
  final String productTitle;
  final double productPrice;
  final String productSize;
  final String productColor;
  final int productQuantity;
  final double totalprice;
  final String createdDate;
  final String id;
  ProductOrderEntity({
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
}
