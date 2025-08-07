// import 'package:clean_e_commarce/core/helper/transiton_helper.dart';
// import 'package:clean_e_commarce/presentation/views/main/auth/login_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/auth/signup_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/auth/splash_screen.dart';
// import 'package:clean_e_commarce/presentation/views/main/auth/verifyOtp_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/cart/cartList_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/category/categoryViews2.dart';
// import 'package:clean_e_commarce/presentation/views/main/home/home_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/product/product_details.dart';
// import 'package:clean_e_commarce/presentation/views/main/product/product_view.dart';
// import 'package:clean_e_commarce/presentation/views/main/wishList/wishList_page.dart';
// import 'package:go_router/go_router.dart';

// class AppRoutes {
//   static const String splashScreen = '/';
//   static const String loginPage = '/login';
//   static const String signUpPage = '/signUp';
//   static const String verifyOtpPage = '/verifyOtp';
//   static const String home = '/homepage';
//   static const String cartListPage = '/cartListPage';
//   static const String categoryPage = '/categoryPage';
//   static const String productPage = '/productPage';
//   static const String ProductDetailsPage = '/productDetailsPage';
//   static const String wishListPage = '/wishListPage';
// }

// final GoRouter appRouter =
//     GoRouter(initialLocation: AppRoutes.splashScreen, routes: [
//   GoRoute(
//       path: AppRoutes.home,
//       pageBuilder: (context, state) => fadeTransition(HomePage())),
//   GoRoute(
//       path: AppRoutes.splashScreen,
//       pageBuilder: (context, state) => fadeTransition(SplashScreen())),
//   GoRoute(
//       path: AppRoutes.loginPage,
//       pageBuilder: (context, state) => fadeTransition(LoginPage())),
//   GoRoute(
//       path: AppRoutes.signUpPage,
//       pageBuilder: (context, state) => fadeTransition(SignupPage())),
//   GoRoute(
//       path: AppRoutes.verifyOtpPage,
//       pageBuilder: (context, state) {
//         final email = state.extra as String;
//         return fadeTransition(VerifyotpPage(email: email));
//       }),
//   GoRoute(
//       path: AppRoutes.categoryPage,
//       pageBuilder: (context, state) => fadeTransition(CategoryScreen())),
//   GoRoute(
//       path: AppRoutes.wishListPage,
//       pageBuilder: (context, state) => fadeTransition(WishlistPage())),
//   GoRoute(
//       path: AppRoutes.cartListPage,
//       pageBuilder: (context, state) => fadeTransition(CartlistPage())),
//   GoRoute(
//       path: AppRoutes.productPage,
//       pageBuilder: (context, state) {
//         final categoryId = state.extra as String;
//         return fadeTransition(ProductView(categoryId: categoryId));
//       }),
//   GoRoute(
//       path: AppRoutes.ProductDetailsPage,
//       pageBuilder: (context, state) {
//         final productId = state.extra as String;
//         return fadeTransition(ProductDetails(productId: productId));
//       }),
// ]);

import 'package:clean_e_commarce/presentation/views/main/mainScreen/main_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:clean_e_commarce/core/helper/transiton_helper.dart';
import 'package:clean_e_commarce/presentation/views/main/auth/login_page.dart';
import 'package:clean_e_commarce/presentation/views/main/auth/signup_page.dart';
import 'package:clean_e_commarce/presentation/views/main/auth/splash_screen.dart';
import 'package:clean_e_commarce/presentation/views/main/auth/verifyOtp_page.dart';
import 'package:clean_e_commarce/presentation/views/main/cart/cartList_page.dart';
import 'package:clean_e_commarce/presentation/views/main/category/categoryViews2.dart';
import 'package:clean_e_commarce/presentation/views/main/home/home_page.dart';
import 'package:clean_e_commarce/presentation/views/main/product/product_details.dart';
import 'package:clean_e_commarce/presentation/views/main/product/product_view.dart';
import 'package:clean_e_commarce/presentation/views/main/wishList/wishList_page.dart';

class AppRoutes {
  static const String splashScreen = '/';
  static const String loginPage = '/login';
  static const String signUpPage = '/signUp';
  static const String verifyOtpPage = '/verifyOtp';
  static const String home = '/homepage';
  static const String cartListPage = '/cartListPage';
  static const String categoryPage = '/categoryPage';
  static const String productPage = '/productPage';
  static const String productDetailsPage = '/productDetailsPage';
  static const String wishListPage = '/wishListPage';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splashScreen,
  routes: [
    GoRoute(
      path: AppRoutes.splashScreen,
      pageBuilder: (context, state) => fadeTransition(const SplashScreen()),
    ),
    GoRoute(
      path: AppRoutes.loginPage,
      pageBuilder: (context, state) => fadeTransition(const LoginPage()),
    ),
    GoRoute(
      path: AppRoutes.signUpPage,
      pageBuilder: (context, state) => fadeTransition(const SignupPage()),
    ),
    GoRoute(
      path: AppRoutes.verifyOtpPage,
      pageBuilder: (context, state) {
        final email = state.extra as String;
        return fadeTransition(VerifyotpPage(email: email));
      },
    ),
    GoRoute(
      path: AppRoutes.productPage,
      pageBuilder: (context, state) {
        final categoryId = state.extra as String;
        return fadeTransition(ProductView(categoryId: categoryId));
      },
    ),
    GoRoute(
      path: AppRoutes.productDetailsPage,
      pageBuilder: (context, state) {
        final productId = state.extra as String;
        return fadeTransition(ProductDetails(productId: productId));
      },
    ),
    ShellRoute(
      builder: (context, state, child) {
        return MainNavigationShell(child: child);
      },
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) => fadeTransition(const HomePage()),
        ),
        GoRoute(
          path: AppRoutes.categoryPage,
          pageBuilder: (context, state) =>
              fadeTransition(const CategoryScreen()),
        ),
        GoRoute(
          path: AppRoutes.cartListPage,
          pageBuilder: (context, state) => fadeTransition(const CartlistPage()),
        ),
        GoRoute(
          path: AppRoutes.wishListPage,
          pageBuilder: (context, state) => fadeTransition(const WishlistPage()),
        ),
      ],
    ),
  ],
);
