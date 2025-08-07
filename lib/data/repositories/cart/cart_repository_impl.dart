import 'package:clean_e_commarce/core/error/failures.dart';
import 'package:clean_e_commarce/data/data_sources/remote/cart_remote_datasource.dart';
import 'package:clean_e_commarce/data/models/cart/cart_model.dart';
import 'package:clean_e_commarce/domain/repositories/cart/cart_repository.dart';
import 'package:dartz/dartz.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDatasource remoteDatasource;

  CartRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, String>> addCart(
      String productId, String color, String size, int Quantity) async {
    try {
      final result =
          await remoteDatasource.addCart(productId, color, size, Quantity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartModel>>> getCartList() async {
    try {
      final result = await remoteDatasource.getCartList();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> updateCart(
      int Quantity, String cartItemId) async {
    try {
      final result = await remoteDatasource.updateCart(Quantity, cartItemId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> deleteCart(String cartItemId) async {
    try {
      final result = await remoteDatasource.deleteCart(cartItemId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
