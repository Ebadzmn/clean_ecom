import 'package:clean_e_commarce/core/appUrls/app_urls.dart';
import 'package:clean_e_commarce/data/data_sources/local/auth_local_datasource.dart';
import 'package:clean_e_commarce/data/data_sources/remote/auth_remote_datasource.dart';
import 'package:clean_e_commarce/data/data_sources/remote/cart_remote_datasource.dart';
import 'package:clean_e_commarce/data/data_sources/remote/wishList_remote_data_source.dart';
import 'package:clean_e_commarce/data/repositories/cart/cart_repository_impl.dart';
import 'package:clean_e_commarce/data/repositories/user/auth_repository_impl.dart';
import 'package:clean_e_commarce/data/repositories/wishlist/wishlist_repository_impl.dart';
import 'package:clean_e_commarce/domain/repositories/cart/cart_repository.dart';
import 'package:clean_e_commarce/domain/repositories/category/category_repository.dart';
import 'package:clean_e_commarce/domain/repositories/product/product_repository.dart';
import 'package:clean_e_commarce/domain/repositories/user/auth_repository.dart';
import 'package:clean_e_commarce/domain/repositories/wishlist/wish_list_repository.dart';
import 'package:clean_e_commarce/domain/usecases/cart/cart_usecase.dart';
import 'package:clean_e_commarce/domain/usecases/user/user_usecase.dart';
import 'package:clean_e_commarce/domain/usecases/wishlist/wish_list_usecase.dart';
import 'package:clean_e_commarce/presentation/blocs/cart/cart_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/navbar/nav_bar_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/wishList/wish_list_bloc.dart';
import 'package:clean_e_commarce/presentation/views/main/home/carosel_slider/carosel_slider_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

// Import your repos, usecases, blocs
import 'package:clean_e_commarce/data/data_sources/remote/category_remote_data_source.dart';
import 'package:clean_e_commarce/data/data_sources/remote/product_remote_data_source.dart';
import 'package:clean_e_commarce/data/repositories/category/category_repository_impl.dart';
import 'package:clean_e_commarce/data/repositories/product/product_repository_impl.dart';
import 'package:clean_e_commarce/domain/usecases/category/category_usecase.dart';
import 'package:clean_e_commarce/domain/usecases/product/product_usecase.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Dio
  sl.registerLazySingleton(() => Dio(BaseOptions(
        baseUrl: AppUrls.baseUrl,
        receiveTimeout: const Duration(seconds: 50),
        connectTimeout: const Duration(seconds: 50),
      )));

  // ✅ Register SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Remote data sources
  sl.registerLazySingleton<CategoryRemoteDataSource>(
      () => CategoryRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<WishlistRemoteDataSource>(
    () => WishlistRemoteDataSourceImpl(
      sl<Dio>(),
      sl<AuthLocalDatasource>(),
    ),
  );

  sl.registerLazySingleton<CartRemoteDatasource>(
    () => CartRemoteDatasourceImpl(
      sl<Dio>(),
      sl<AuthLocalDatasource>(),
    ),
  );

  sl.registerLazySingleton<AuthRemoteDatasource>(
      () => AuthRemoteDataSourceImpl(sl()));
  // Make sure to register SharedPreferences or your prefs provider before this line
  sl.registerLazySingleton<AuthLocalDatasource>(
      () => AuthLocalDataSourceImpl(prefs: sl()));

  // Repositories - **interface type register করতে হবে**
  sl.registerLazySingleton<CategoryRepository>(
      () => CategoryRepositoryImpl(sl()));

  sl.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(sl()));
  sl.registerLazySingleton<WishListRepository>(
      () => WishlistRepositoryImpl(sl()));

  sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(sl()));

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
        local: sl<AuthLocalDatasource>(),
        remote: sl<AuthRemoteDatasource>(), // ✅ Fixed
      ));

  // UseCases
  sl.registerLazySingleton(() => GetPaginatedCategoriesUseCase(sl()));
  sl.registerLazySingleton(() => GetPaginatedProductUseCase(sl()));
  sl.registerLazySingleton(() => SignInUser(sl()));
  sl.registerLazySingleton(() => SignUpUser(sl()));
  sl.registerLazySingleton(() => VerifyOtp(sl()));
  sl.registerLazySingleton(() => GetProductDetailsById(sl()));
  sl.registerLazySingleton(() => AddtoWishListUsecase(sl()));
  sl.registerLazySingleton(() => AddCartUsecase(sl()));
  sl.registerLazySingleton<CartListUsecase>(() => CartListUsecase(sl()));
  sl.registerLazySingleton<CartUpdateUsecase>(() => CartUpdateUsecase(sl()));
  sl.registerLazySingleton<CartDeleteUsecase>(() => CartDeleteUsecase(sl()));

  // Blocs
  sl.registerFactory(() => CategoryBloc(sl()));
  sl.registerFactory(() => CaroselSliderBloc());
  sl.registerFactory(() => ProductOptionBloc());
  sl.registerFactory(() => NavBarBloc());

  sl.registerFactory(() => CartBloc(sl<CartRepository>(), sl<AddCartUsecase>(),
      sl<CartListUsecase>(), sl<CartUpdateUsecase>(), sl<CartDeleteUsecase>()));

  sl.registerFactory(
      () => WishListBloc(sl<AddtoWishListUsecase>(), sl<WishListRepository>()));
  sl.registerFactory(() => ProductBloc(
        sl<GetPaginatedProductUseCase>(),
        sl<GetProductDetailsById>(),
      ));

  sl.registerFactory(() => UserBloc(sl<AuthRepository>(), sl<SignInUser>(),
      sl<AuthLocalDatasource>(), sl<SignUpUser>(), sl<VerifyOtp>()));
}
