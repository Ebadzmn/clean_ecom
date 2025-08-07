import 'package:clean_e_commarce/data/models/product/product_model.dart';

class WishlistItemModel {
  final ProductModel productModel;

  WishlistItemModel({required this.productModel});

  factory WishlistItemModel.fromJson(Map<String, dynamic> jsonData) {
    return WishlistItemModel(
      productModel: ProductModel.fromJson(jsonData['product']),
    );
  }
  ProductModel toProductModel() => productModel;
}
