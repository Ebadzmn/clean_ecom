import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/data_sources/remote/wishList_remote_data_source.dart';
import 'package:clean_e_commarce/data/models/wishList/wishList_models.dart';
import 'package:clean_e_commarce/domain/repositories/wishlist/wish_list_repository.dart';
import 'package:dartz/dartz.dart';

class WishlistRepositoryImpl implements WishListRepository {
  final WishlistRemoteDataSource remoteDataSource;

  WishlistRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, String>> addtoWishList(String productId) async {
    try {
      final result = await remoteDataSource.addtoWishList(productId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WishlistItemModel>>> getWishList(
      int page, int count) async {
    try {
      final result = await remoteDataSource.getWishList(page, count);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
