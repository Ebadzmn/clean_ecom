import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/wishList/wishList_models.dart';
import 'package:dartz/dartz.dart';

abstract class WishListRepository {
  Future<Either<Failure, String>> addtoWishList(String productId);
  Future<Either<Failure, List<WishlistItemModel>>> getWishList(
      int page, int count);
  // Future<Either<Failure, List<Product>>> getWishList(int page, int count);
}
