import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<Category>>> getCategories(int page, int count);
}
