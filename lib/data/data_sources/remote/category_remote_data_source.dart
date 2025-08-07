import 'package:clean_e_commarce/data/models/category/category_model.dart';
import 'package:dio/dio.dart';

abstract class CategoryRemoteDataSource {
  Future<List<CategoryModel>> getCategories(int page, int count);
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final Dio dio;

  CategoryRemoteDataSourceImpl(this.dio);

  @override
  Future<List<CategoryModel>> getCategories(int page, int count) async {
    final response = await dio.get('/categories', queryParameters: {
      'page': page,
      'count': count,
    });

    final results = response.data['data']['results'] as List;

    return results.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
