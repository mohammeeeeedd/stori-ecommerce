class AddToCartReq {
  final String productId;
  final String productImage;
  final String productTitle;
  final double productPrice;
  final String productSize;
  final String productColor;
  final int productQuantity;
  final double totalprice;
  final String createdDate;

  AddToCartReq({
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

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
