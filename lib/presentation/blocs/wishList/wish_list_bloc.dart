import 'package:bloc/bloc.dart';
import 'package:clean_e_commarce/data/models/wishList/wishList_models.dart';
import 'package:clean_e_commarce/domain/repositories/wishlist/wish_list_repository.dart';
import 'package:clean_e_commarce/domain/usecases/wishlist/wish_list_usecase.dart';
import 'package:equatable/equatable.dart';

part 'wish_list_event.dart';
part 'wish_list_state.dart';

class WishListBloc extends Bloc<WishListEvent, WishListState> {
  final WishListRepository repository;
  final AddtoWishListUsecase addtoWishListUsecase;

  int page = 1;
  final int count = 10;
  bool isFetching = false;
  List<WishlistItemModel> allWishlistItems = [];
  WishListBloc(this.addtoWishListUsecase, this.repository)
      : super(WishListInitial()) {
    on<addWishListEvent>(_onAddToWishList);
    on<FetchWishListEvent>(_onWishList);
  }

  Future<void> _onWishList(
      FetchWishListEvent event, Emitter<WishListState> emit) async {
    if (isFetching) return;
    isFetching = true;

    if (event.page == 1) {
      emit(WishListLoading());
      allWishlistItems.clear();
    }

    final result = await repository.getWishList(event.page, event.count);

    result.fold((Failure) {
      isFetching = false;
      emit(WishListError(Failure.message));
    }, (items) {
      if (event.page == 1) {
        allWishlistItems = items;
      } else {
        allWishlistItems.addAll(items);
      }

      final hasReachedMax = items.length < event.count;

      emit(wishListLoad(allWishlistItems, hasReachedMax));

      if (hasReachedMax) {
        page = event.page + 1;
      }

      isFetching = false;
    });
  }

  Future<void> _onAddToWishList(
      addWishListEvent event, Emitter<WishListState> emit) async {
    emit(WishListLoading());
    final result = await addtoWishListUsecase(event.productId);

    result.fold((Failure) => emit(WishListError(Failure.message)),
        (message) => emit(wishListSuccess(message)));
  }
}
