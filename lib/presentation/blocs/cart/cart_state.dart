part of 'cart_bloc.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartListLoad extends CartState {
  final List<CartModel> cartItem;

  const CartListLoad({required this.cartItem});

  @override
  List<Object> get props => [cartItem];
}

final class addCartSuccess extends CartState {
  final String message;

  const addCartSuccess(this.message);
}

final class updateCartSuccess extends CartState {
  final String message;

  const updateCartSuccess(this.message);
}

final class deleteCartSuccess extends CartState {
  final String message;

  const deleteCartSuccess(this.message);
}

final class CartError extends CartState {
  final String message;

  const CartError(this.message);
}
