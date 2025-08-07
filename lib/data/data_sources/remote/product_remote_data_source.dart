import 'package:clean_e_commarce/core/appUrls/app_urls.dart';
import 'package:clean_e_commarce/data/models/product/product_model.dart';
import 'package:clean_e_commarce/data/models/product/product_response_model.dart';
import 'package:dio/dio.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProduct(int page, int count, String categoryId);
  Future<ProductModel> getProductById(String id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getProduct(
      int page, int count, String categoryId) async {
    final response = await dio.get('/products', queryParameters: {
      'page': page,
      'count': count,
      'category': categoryId
    });
    print('Product response: ${response.data}');

    final results = response.data['data']['results'];
    if (results is List) {
      return results.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  // @override
  // Future<ProductModel> getProductById(String id) async {
  //   final response = await dio.get(AppUrls.productDetailsById(id));

  //   final result = ProductResponseModel.fromJson(response.data);
  //   print("🟡 API response: ${result}");
  //   return result.data;
  // }

  @override
  Future<ProductModel> getProductById(String id) async {
    print('➡️ getProductById called with id: $id');
    try {
      final response = await dio.get(AppUrls.productDetailsById(id));
      print('🟢 Response status code: ${response.statusCode}');
      final result = ProductResponseModel.fromJson(response.data);
      print("🟡 API response: $result");
      return result.data;
    } catch (e, st) {
      print('❌ Exception in getProductById: $e');
      print(st);
      rethrow;
    }
  }
}
