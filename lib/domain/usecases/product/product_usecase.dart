import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/domain/repositories/product/product_repository.dart';
import 'package:clean_e_commarce/domain/usecases/category/usecase.dart';
import 'package:dartz/dartz.dart';

class GetPaginatedProductUseCase implements UseCase<List<Product>, PageParams> {
  final ProductRepository repository;

  GetPaginatedProductUseCase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(PageParams params) {
    return repository.getProduct(params.page, params.count, params.categoryId);
  }
}

class PageParams {
  final int page;
  final int count;
  final String categoryId;

  PageParams(this.page, this.count, this.categoryId);
}

class GetProductDetailsById {
  final ProductRepository repository;

  GetProductDetailsById(this.repository);

  Future<Either<Failure, Product>> call(String id) {
    return repository.getProductById(id);
  }
}
