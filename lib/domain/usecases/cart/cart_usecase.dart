import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/cart/cart_model.dart';
import 'package:clean_e_commarce/domain/repositories/cart/cart_repository.dart';
import 'package:dartz/dartz.dart';

class AddCartUsecase {
  final CartRepository repository;

  AddCartUsecase(this.repository);

  Future<Either<Failure, String>> call(
      String productId, String color, String size, int Quantity) {
    return repository.addCart(productId, color, size, Quantity);
  }
}

class CartUpdateUsecase {
  final CartRepository repository;

  CartUpdateUsecase(this.repository);

  Future<Either<Failure, String>> call(int Quantity, String cartItemId) {
    return repository.updateCart(Quantity, cartItemId);
  }
}

class CartListUsecase {
  final CartRepository repository;

  CartListUsecase(this.repository);

  Future<Either<Failure, List<CartModel>>> call() {
    return repository.getCartList();
  }
}

class CartDeleteUsecase {
  final CartRepository repository;

  CartDeleteUsecase(this.repository);

  Future<Either<Failure, String>> call(String cartItemId) {
    return repository.deleteCart(cartItemId);
  }
}
