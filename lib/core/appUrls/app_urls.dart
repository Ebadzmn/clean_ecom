class AppUrls {
  static const String baseUrl = 'https://ecom-rs8e.onrender.com/api';
  static const String signUpUrls = '/auth/signup';
  static const String signInUrls = '/auth/login';
  static const String WishList = '/wishlist';
  static const String cart = '/cart';
  static const String verifyOtpUrl = '/auth/verify-otp';
  static String productDetailsById(String id) => '/products/id/$id';
}
