import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_event.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductOptionBloc extends Bloc<ProductOptionEvent, ProductOptionState> {
  ProductOptionBloc() : super(const ProductOptionInitial()) {
    on<SelectColor>((event, emit) {
      emit(
        (state as ProductOptionInitial).copyWith(selectedColor: event.color),
      );
    });

    on<SelectSize>((event, emit) {
      emit(
        (state as ProductOptionInitial).copyWith(selectedSize: event.size),
      );
    });

    on<IncreamentQuantity>((event, emit) {
      emit(
        (state as ProductOptionInitial).copyWith(quantity: state.quantity + 1),
      );
    });

    on<DecreamentQuantity>((event, emit) {
      if (state.quantity > 1) {
        emit(
          (state as ProductOptionInitial)
              .copyWith(quantity: state.quantity - 1),
        );
      }
    });
  }
}
