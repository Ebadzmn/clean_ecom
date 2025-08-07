import 'package:clean_e_commarce/core/appUrls/app_urls.dart';
import 'package:clean_e_commarce/data/data_sources/local/auth_local_datasource.dart';
import 'package:clean_e_commarce/data/models/cart/cart_model.dart';
import 'package:dio/dio.dart';

abstract class CartRemoteDatasource {
  Future<String> addCart(
      String productId, String color, String size, int Quantity);
  Future<List<CartModel>> getCartList();

  Future<String> updateCart(int Quantity, String cartItemId);

  Future<String> deleteCart(String cartItemId);
}

class CartRemoteDatasourceImpl implements CartRemoteDatasource {
  final Dio dio;
  final AuthLocalDatasource authLocalDatasource;

  CartRemoteDatasourceImpl(this.dio, this.authLocalDatasource);

  @override
  Future<String> addCart(
      String productId, String color, String size, int Quantity) async {
    final token = await authLocalDatasource.getToken();
    try {
      final response = await dio.post(AppUrls.cart,
          data: {
            'product': productId,
            'color': color,
            'size': size,
            'quantity': Quantity
          },
          options: Options(headers: {
            'token': '$token',
            'Content-Type': 'application/json',
          }));

      if (response.statusCode == 201) {
        return response.data['msg'];
      } else {
        throw Exception('Failed to add');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print("❌ Unauthorized: Token expired or invalid");
      } else {
        print("❌ Dio error: ${e.message},${e.response}");
      }
      rethrow;
    } catch (e) {
      print("❌ Unexpected error: $e");
      rethrow;
    }
  }

  @override
  Future<List<CartModel>> getCartList() async {
    try {
      final token = await authLocalDatasource.getToken();

      final response = await dio.get(AppUrls.cart,
          options: Options(headers: {'token': token}));
      if (response.statusCode == 200) {
        final results = response.data['data']['results'] as List;
        return results.map((item) {
          return CartModel.fromJson(item);
        }).toList();
      } else {
        print("❌ CartList fetch failed: ${response.data['msg']}");
        return [];
      }
    } catch (e) {
      print('Cart List error: $e');
      return [];
    }
  }

  @override
  Future<String> updateCart(int Quantity, String cartItemId) async {
    final token = await authLocalDatasource.getToken();
    try {
      // final response = await dio.put('${AppUrls.cart}/$cartItemId');
      final response = await dio.patch('${AppUrls.cart}/$cartItemId',
          options: Options(headers: {
            'token': '$token',
            "Content-Type": "application/json",
          }),
          // queryParameters: {'cart_item_id': cartItemId},
          data: {'quantity': Quantity});

      if (response.statusCode == 200) {
        print(response.data);
        return response.data['msg'];
      } else {
        print(response);
        throw Exception('Failed to update cart: ${response.data['msg']}');
      }
    } catch (e) {
      print(e);
      throw Exception('Cart update failed: $e');
    }
  }

  @override
  Future<String> deleteCart(String cartItemId) async {
    final token = await authLocalDatasource.getToken();

    try {
      final response = await dio.delete('${AppUrls.cart}/$cartItemId',
          options: Options(headers: {'token': '$token'}));

      if (response.statusCode == 200) {
        return response.data['msg'];
      } else {
        print(response);
        throw Exception('Failed to delete cart: ${response.data['msg']}');
      }
    } catch (e) {
      print(e);
      throw Exception('Cart Delete failed: $e');
    }
  }
}
