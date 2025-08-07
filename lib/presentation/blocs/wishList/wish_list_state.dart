part of 'wish_list_bloc.dart';

sealed class WishListState extends Equatable {
  const WishListState();

  @override
  List<Object> get props => [];
}

final class WishListInitial extends WishListState {}

class WishListLoading extends WishListState {}

class wishListSuccess extends WishListState {
  final String message;

  const wishListSuccess(this.message);
}

class wishListLoad extends WishListState {
  final List<WishlistItemModel> products;
  final bool hasReachedMax;

  const wishListLoad(this.products, this.hasReachedMax);
  @override
  List<Object> get props => [products, hasReachedMax];
}

class WishListError extends WishListState {
  final String message;

  const WishListError(this.message);
}
