import 'package:clean_e_commarce/core/router/app_router.dart';
import 'package:clean_e_commarce/presentation/blocs/cart/cart_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/navbar/nav_bar_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/wishList/wish_list_bloc.dart';
import 'package:clean_e_commarce/presentation/views/main/home/carosel_slider/carosel_slider_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:clean_e_commarce/presentation/views/injection_container.dart'
    as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // GetIt service locator init
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CategoryBloc>(
          create: (_) => di.sl<CategoryBloc>(),
        ),
        BlocProvider<ProductBloc>(
          create: (_) => di.sl<ProductBloc>(),
        ),

        BlocProvider<ProductOptionBloc>(
          create: (_) => di.sl<ProductOptionBloc>(),
        ),
        // BlocProvider<WishListBloc>(
        //   create: (_) => di.sl<WishListBloc>(),
        // ),

        BlocProvider<WishListBloc>(
          create: (_) => di.sl<WishListBloc>()
            ..add(const FetchWishListEvent(page: 1, count: 10)),
        ),

        BlocProvider<CartBloc>(
          create: (_) => di.sl<CartBloc>(),
        ),
        BlocProvider<NavBarBloc>(
          create: (_) => di.sl<NavBarBloc>(),
        ),
        BlocProvider<CaroselSliderBloc>(
          create: (_) => di.sl<CaroselSliderBloc>(),
        ),

        BlocProvider<UserBloc>(
          create: (_) => di.sl<UserBloc>()..add(CheckSignInStatusEvent()),
        ),
      ],
      child: MaterialApp.router(
        title: 'E-commerce App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        routerConfig: appRouter,
      ),
    );
  }
}
