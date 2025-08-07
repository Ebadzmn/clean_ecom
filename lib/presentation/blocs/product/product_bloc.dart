import 'package:bloc/bloc.dart';
import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/domain/usecases/product/product_usecase.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_event.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetPaginatedProductUseCase useCase;
  final GetProductDetailsById getProductDetailsById;

  int page = 1;
  bool isFetching = false;
  List<Product> allProducts = [];
  String? currentCategoryId;

  ProductBloc(this.useCase, this.getProductDetailsById)
      : super(ProductInitial()) {
    on<FetchProductPageEvent>(_onFetchProduct);
    on<FetchProductDetailsIdEvent>(_onFetchProductDetails);
  }

  Future<void> _onFetchProductDetails(
      FetchProductDetailsIdEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final result = await getProductDetailsById(event.id);
    result.fold((Failure) => (ProductError(Failure.message)),
        (products) => (emit(ProductDetailsLoad(products: products))));
  }

  Future<void> _onFetchProduct(
    FetchProductPageEvent event,
    Emitter<ProductState> emit,
  ) async {
    if (isFetching) return;

    final isNewCategory = currentCategoryId != event.categoryId;

    // ✅ If new category, reset everything
    if (isNewCategory) {
      currentCategoryId = event.categoryId;
      page = 1;
      allProducts = [];
      emit(ProductInitial());
      emit(ProductLoading()); // this clears UI before loading
    }

    isFetching = true;

    final result =
        await useCase(PageParams(page, event.count, event.categoryId));

    result.fold(
      (failure) {
        emit(ProductError(failure.message));
        isFetching = false;
      },
      (products) {
        final hasReachedMax = products.length < event.count;

        allProducts.addAll(products);

        emit(ProductPageLoaded(
          List<Product>.from(allProducts),
          hasReachedMax: hasReachedMax,
        ));

        if (!hasReachedMax) {
          page++;
        }

        isFetching = false;
      },
    );
  }
}
