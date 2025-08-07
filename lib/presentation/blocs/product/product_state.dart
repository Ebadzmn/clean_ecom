import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:equatable/equatable.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductDetailsLoad extends ProductState {
  final Product products;

  const ProductDetailsLoad({required this.products});

  @override
  List<Object> get props => [products];
}

final class ProductPageLoaded extends ProductState {
  final List<Product> products;
  final bool hasReachedMax;

  const ProductPageLoaded(this.products, {this.hasReachedMax = false});

  @override
  List<Object> get props => [products, hasReachedMax];
}

final class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object> get props => [message];
}
