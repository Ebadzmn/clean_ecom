import 'package:equatable/equatable.dart';

class CategoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchCategoryPageEvent extends CategoryEvent {
  final int page;
  final int limit;

  FetchCategoryPageEvent(this.page, this.limit);

  @override
  List<Object?> get props => [page, limit];
}
