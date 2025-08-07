import 'package:clean_e_commarce/data/models/product/product_model.dart';

class CartModel {
  final ProductModel productModel;
  int quantity;
  final String id;
  final String? color;
  final String? size;

  CartModel(
      {required this.productModel,
      required this.id,
      required this.quantity,
      required this.color,
      required this.size});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
        productModel: ProductModel.fromJson(json['product']),
        id: json['_id'] ?? '',
        quantity: json['quantity'] ?? '',
        color: json['color'] ?? '',
        size: json['size'] ?? '');
  }
}
