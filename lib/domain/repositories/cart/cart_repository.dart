import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/models/cart/cart_model.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepository {
  Future<Either<Failure, String>> addCart(
      String productId, String color, String size, int Quantity);

  Future<Either<Failure, List<CartModel>>> getCartList();

  Future<Either<Failure, String>> updateCart(int Quantity, String cartItemId);

  Future<Either<Failure, String>> deleteCart(String cartItemId);
}
