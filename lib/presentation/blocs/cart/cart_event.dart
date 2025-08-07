part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class addCartEvent extends CartEvent {
  final String productId;
  final String color;
  final String size;
  final int Quantity;

  const addCartEvent(
      {required this.productId,
      required this.color,
      required this.size,
      required this.Quantity});
}

class updateCartEvent extends CartEvent {
  final String cartItemId;
  final int Quantity;

  const updateCartEvent({required this.cartItemId, required this.Quantity});
}

class deleteCartEvent extends CartEvent {
  final String cartItemId;

  const deleteCartEvent({required this.cartItemId});
}

class fetchCartListEvent extends CartEvent {}
