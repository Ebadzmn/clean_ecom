import 'package:clean_e_commarce/data/models/product/product_model.dart';

class WishlistResponseModel {
  final int code;
  final String status;
  final String message;
  final List<ProductModel> data;

  WishlistResponseModel(
      {required this.code,
      required this.status,
      required this.message,
      required this.data});

  factory WishlistResponseModel.fromJson(Map<String, dynamic> json) {
    return WishlistResponseModel(
      code: json['code'],
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => ProductModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
