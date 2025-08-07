import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class NoParams {}

/// Generic UseCase base class
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}
