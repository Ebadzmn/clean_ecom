import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';
import 'package:clean_e_commarce/domain/usecases/category/category_usecase.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_event.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetPaginatedCategoriesUseCase useCase;

  int page = 1;
  bool isFetching = false;
  List<Category> allCategories = [];

  CategoryBloc(this.useCase) : super(CategoryInitial()) {
    on<FetchCategoryPageEvent>(_onFetchCategory);
  }

  Future<void> _onFetchCategory(
    FetchCategoryPageEvent event,
    Emitter<CategoryState> emit,
  ) async {
    if (isFetching) return;

    isFetching = true;

    final result = await useCase(PageParams(event.page, event.limit));
    result.fold(
      (failure) {
        emit(CategoryPageError(failure.message));
        isFetching = false;
      },
      (categories) {
        page++;
        allCategories.addAll(categories);

        emit(CategoryPageLoaded(
          List.from(allCategories),
          hasReachedMax: categories.length < event.limit,
        ));
        isFetching = false;
      },
    );
  }
}
