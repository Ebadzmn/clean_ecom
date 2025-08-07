import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class FetchProductPageEvent extends ProductEvent {
  final int page;
  final int count;
  final String categoryId;

  const FetchProductPageEvent({
    required this.page,
    required this.count,
    required this.categoryId,
  });
  @override
  List<Object> get props => [page, count, categoryId];
}

class FetchProductDetailsIdEvent extends ProductEvent {
  final String id;

  const FetchProductDetailsIdEvent({required this.id});

  @override
  List<Object> get props => [id];
}
