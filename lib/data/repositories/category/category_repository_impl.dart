// class CategoryRepositoryImpl implements CategoryRepository {
//   final CategoryRemoteDataSource remoteDataSource;

//   CategoryRepositoryImpl({required this.remoteDataSource});

//   @override
//   Future<Either<Failures, Categoryresponse>> getCategory(int page) async {
//     // TODO: implement getCategory
//     try {
//       final response = await remoteDataSource.getCategory(page);
//       return Right(Categoryresponse(
//           categories: response.categories,
//           total: response.total,
//           next: response.next,
//           lastPage: response.lastPage));
//     } catch (e) {
//       return Left(ServerFailure(''));
//     }
//   }
// }

import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/data_sources/remote/category_remote_data_source.dart';
import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';

import 'package:clean_e_commarce/domain/repositories/category/category_repository.dart';
import 'package:dartz/dartz.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;

  CategoryRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Category>>> getCategories(
      int page, int count) async {
    try {
      final result = await remoteDataSource.getCategories(page, count);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
