import 'package:clean_e_commarce/core/appUrls/app_urls.dart';
import 'package:clean_e_commarce/data/data_sources/local/auth_local_datasource.dart';
import 'package:clean_e_commarce/data/models/wishList/wishList_models.dart';
import 'package:dio/dio.dart';

// abstract class WishlistRemoteDataSource {
//   Future<String> addtoWishList(String productId);
// }

// class WishlistRemoteDataSourceImpl implements WishlistRemoteDataSource {
//   final Dio dio;

//   WishlistRemoteDataSourceImpl(this.dio);
//   @override
//   Future<String> addtoWishList(String productId) async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');
//     final response = await dio.post(AppUrls.addToWishList,
//         data: {'productId': productId},
//         options: Options(headers: {
//           'Authorization': 'Bearer $token',
//           'Content-Type': 'application/json',
//         }));
//     if (response.statusCode == 201) {
//       return response.data['msg'];
//     }
//     throw Exception('Failed to add to wishlist');
//   }
// }

abstract class WishlistRemoteDataSource {
  Future<String> addtoWishList(String productId);
  Future<List<WishlistItemModel>> getWishList(int page, int count);
}

class WishlistRemoteDataSourceImpl implements WishlistRemoteDataSource {
  final Dio dio;
  final AuthLocalDatasource authLocalDatasource;

  WishlistRemoteDataSourceImpl(this.dio, this.authLocalDatasource);

  @override
  Future<String> addtoWishList(String productId) async {
    final token = await authLocalDatasource.getToken();
    try {
      final response = await dio.post(
        AppUrls.WishList,
        data: {'product': productId},
        options: Options(
          headers: {
            'token': '$token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 201) {
        return response.data['msg'];
      } else {
        throw Exception('Failed to add to wishlist');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print("❌ Unauthorized: Token expired or invalid");
      } else {
        print("❌ Dio error: ${e.message}");
      }
      rethrow;
    } catch (e) {
      print("❌ Unexpected error: $e");
      rethrow;
    }
  }

  @override
  Future<List<WishlistItemModel>> getWishList(int page, int count) async {
    try {
      final token = await authLocalDatasource.getToken();

      final response = await dio.get(
        AppUrls.WishList,
        options: Options(headers: {
          'token': token,
        }),
        queryParameters: {
          'page': page,
          'count': count,
        },
      );

      if (response.statusCode == 200 && response.data['status'] == 'success') {
        final results = response.data['data']['results'] as List;

        return results.map((item) {
          print('Wishlist item raw: $item');
          print('Type of product: ${item['product'].runtimeType}');
          return WishlistItemModel.fromJson(item);
        }).toList();
      } else {
        print("❌ Wishlist fetch failed: ${response.data['msg']}");
        return [];
      }
    } catch (e) {
      print("❌ Wishlist fetch error: $e");
      return [];
    }
  }

  // Future<List<WishlistItemModel>> getWishList(int page, int count) async {
  //   final token = await authLocalDatasource.getToken();
  //   final response = await dio.get(
  //     AppUrls.WishList,
  //     options: Options(headers: {
  //       'token': token,
  //     }),
  //     queryParameters: {'page': page, 'count': count},
  //   );

  //   final results = response.data['data']['results'];
  //   for (var item in results) {
  //     print('Wishlist item raw: $item');
  //     print('Type of product: ${item['product'].runtimeType}');
  //   }
  //   return results
  //       .map((item) => WishlistItemModel.fromJson(item as Map<String, dynamic>))
  //       .toList();
  // }
}
