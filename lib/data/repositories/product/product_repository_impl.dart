import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/data_sources/remote/product_remote_data_source.dart';
import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/domain/repositories/product/product_repository.dart';
import 'package:dartz/dartz.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Product>>> getProduct(
      int page, int count, String categoryId) async {
    try {
      final result = await remoteDataSource.getProduct(page, count, categoryId);
      // final productEntities = result.map((model) => model.toEntity()).toList();

      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductById(String id) async {
    try {
      final result = await remoteDataSource.getProductById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
