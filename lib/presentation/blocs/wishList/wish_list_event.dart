part of 'wish_list_bloc.dart';

abstract class WishListEvent extends Equatable {
  const WishListEvent();

  @override
  List<Object> get props => [];
}

class addWishListEvent extends WishListEvent {
  final String productId;

  const addWishListEvent({required this.productId});
}

class FetchWishListEvent extends WishListEvent {
  final int page;
  final int count;

  const FetchWishListEvent({required this.page, required this.count});
  @override
  List<Object> get props => [page, count];
}
