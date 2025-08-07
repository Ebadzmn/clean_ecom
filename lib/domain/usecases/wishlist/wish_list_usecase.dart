import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/wishList/wishList_models.dart';
import 'package:clean_e_commarce/domain/repositories/wishlist/wish_list_repository.dart';
import 'package:dartz/dartz.dart';

class AddtoWishListUsecase {
  final WishListRepository repository;

  AddtoWishListUsecase(this.repository);

  Future<Either<Failure, String>> call(String productId) {
    return repository.addtoWishList(productId);
  }
}

class WishListUsecase {
  final WishListRepository repository;

  WishListUsecase(this.repository);

  Future<Either<Failure, List<WishlistItemModel>>> call(int page, int count) {
    return repository.getWishList(page, count);
  }
}
