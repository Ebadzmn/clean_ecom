import 'package:bloc/bloc.dart';
import 'package:clean_e_commarce/data/models/cart/cart_model.dart';
import 'package:clean_e_commarce/domain/repositories/cart/cart_repository.dart';
import 'package:clean_e_commarce/domain/usecases/cart/cart_usecase.dart';
import 'package:equatable/equatable.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;
  final AddCartUsecase addCartUsecase;
  final CartListUsecase cartListUsecase;
  final CartUpdateUsecase cartUpdateUsecase;
  final CartDeleteUsecase cartDeleteUsecase;
  CartBloc(this.repository, this.addCartUsecase, this.cartListUsecase,
      this.cartUpdateUsecase, this.cartDeleteUsecase)
      : super(CartInitial()) {
    on<addCartEvent>(_onAddCart);
    on<fetchCartListEvent>(_onCartList);
    on<updateCartEvent>(_onCartUpdate);
    on<deleteCartEvent>(_onCartDelete);
  }

  Future<void> _onCartList(
      fetchCartListEvent event, Emitter<CartState> emit) async {
    emit(CartLoading());

    final result = await cartListUsecase();
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (cartList) => emit(CartListLoad(cartItem: cartList)),
    );
  }

  Future<void> _onAddCart(addCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoading());
    final result = await addCartUsecase(
        event.productId, event.color, event.size, event.Quantity);
    result.fold((Failure) => emit(CartError(Failure.message)),
        (message) => emit(addCartSuccess(message)));
  }

  Future<void> _onCartDelete(
      deleteCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoading());

    final deleteResult = await cartDeleteUsecase(event.cartItemId);
    if (emit.isDone) return;

    return deleteResult.fold((Failure) => emit(CartError(Failure.message)),
        (_) async {
      final listResult = await cartListUsecase();
      if (emit.isDone) return;
      listResult.fold((Failure) => emit(CartError(Failure.message)),
          (cartList) => emit(CartListLoad(cartItem: cartList)));
    });
  }

  Future<void> _onCartUpdate(
    updateCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(CartLoading());

    final updateResult =
        await cartUpdateUsecase(event.Quantity, event.cartItemId);
    if (emit.isDone) return;

    return updateResult.fold(
      (failure) => emit(CartError(failure.message)),
      (_) async {
        final listResult = await cartListUsecase();
        if (emit.isDone) return;

        listResult.fold(
          (failure) => emit(CartError(failure.message)),
          (cartList) => emit(CartListLoad(cartItem: cartList)),
        );
      },
    );
  }

  // Future<void> _onCartUpdate(
  //     updateCartEvent event, Emitter<CartState> emit) async {
  //   final result = await cartUpdateUsecase(event.Quantity, event.cartItemId);

  //   if (emit.isDone) return;

  //   if (result.isLeft()) {
  //     final failure = result.fold((f) => f, (_) => throw UnimplementedError());
  //     emit(CartError(failure.message));
  //   } else {
  //     final updatedCart = await cartListUsecase();

  //     if (emit.isDone) return;

  //     updatedCart.fold(
  //       (failure) => emit(CartError(failure.message)),
  //       (cartList) => emit(CartListLoad(cartItem: cartList)),
  //     );
  //   }
  // }
}
