import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';
import 'package:clean_e_commarce/domain/repositories/category/category_repository.dart';
import 'package:clean_e_commarce/domain/usecases/category/usecase.dart';
import 'package:dartz/dartz.dart';

class GetPaginatedCategoriesUseCase
    implements UseCase<List<Category>, PageParams> {
  final CategoryRepository repository;

  GetPaginatedCategoriesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Category>>> call(PageParams params) {
    return repository.getCategories(params.page, params.count);
  }
}

class PageParams {
  final int page;
  final int count;

  PageParams(this.page, this.count);
}
