import 'package:clean_e_commarce/data/models/product/product_model.dart';

class ProductResponseModel {
  final int code;
  final String status;
  final String message;
  final ProductModel data;

  ProductResponseModel(
      {required this.code,
      required this.status,
      required this.message,
      required this.data});

  factory ProductResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductResponseModel(
        code: json['code'] ?? 0,
        status: json['status'] ?? '',
        message: json['message'] ?? '',
        data: ProductModel.fromJson(json['data'] ?? {}));
  }
}
