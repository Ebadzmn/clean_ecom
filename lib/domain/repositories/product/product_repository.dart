import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:dartz/dartz.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProduct(
      int page, int count, String categoryId);

  Future<Either<Failure, Product>> getProductById(String id);
}
