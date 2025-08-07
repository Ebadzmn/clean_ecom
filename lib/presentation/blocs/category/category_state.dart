import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';
import 'package:equatable/equatable.dart';

abstract class CategoryState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CategoryInitial extends CategoryState {}

class CategoryPageLoading extends CategoryState {}

class CategoryPageLoaded extends CategoryState {
  final List<Category> categories;
  final bool hasReachedMax;

  CategoryPageLoaded(this.categories, {this.hasReachedMax = false});

  @override
  List<Object?> get props => [categories, hasReachedMax];
}

class CategoryPageError extends CategoryState {
  final String message;

  CategoryPageError(this.message);

  @override
  List<Object?> get props => [message];
}
