// router/route_paths.dart

class RoutePaths {
  RoutePaths._();

  // ── Splash ─────────────────────────────────────
  static const splash = '/splash';

  // ── Auth ───────────────────────────────────────
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const forgotPassword = '/auth/forgot-password';
  static const verifyOtp = '/auth/verify-otp';

  // ── Onboarding ─────────────────────────────────
  static const onboarding = '/onboarding';
  static const onboardingStep1 = '/onboarding/step-1';
  static const onboardingStep2 = '/onboarding/step-2';
  static const onboardingStep3 = '/onboarding/step-3';

  // ── Home ───────────────────────────────────────
  static const home = '/home';
  static const notifications = '/home/notifications';
  static const search = '/home/search';

  // ── Shop ───────────────────────────────────────
  static const shop = '/shop';
  static const shopCategory = '/shop/category/:categoryId';
  static const productDetail = '/shop/product/:productId';
  static const productReviews = '/shop/product/:productId/reviews';
  static const addReview = '/shop/product/:productId/reviews/add';

  // ── Cart / Checkout ────────────────────────────
  static const cart = '/cart';
  static const checkout = '/cart/checkout';
  static const payment = '/cart/checkout/payment';
  static const orderSuccess = '/cart/checkout/success';

  // ── Orders ─────────────────────────────────────
  static const orders = '/orders';
  static const orderDetail = '/orders/:orderId';
  static const orderTracking = '/orders/:orderId/tracking';

  // ── Profile ────────────────────────────────────
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const changePassword = '/profile/change-password';

  // ── Settings ───────────────────────────────────
  static const settings = '/settings';
  static const settingsAccount = '/settings/account';
  static const settingsNotifications = '/settings/notifications';
  static const settingsTheme = '/settings/theme';

  // ── Admin ──────────────────────────────────────
  static const adminDashboard = '/admin';
  static const adminUsers = '/admin/users';
  static const adminUserDetail = '/admin/users/:userId';
  static const adminProducts = '/admin/products';
  static const adminOrders = '/admin/orders';
  static const adminReports = '/admin/reports';

  // ── Support ────────────────────────────────────
  static const support = '/support';
  static const supportChat = '/support/chat';

  // ── Static ─────────────────────────────────────
  static const about = '/about';
  static const terms = '/terms';
  static const notFound = '/404';

  // ── Path builders ──────────────────────────────
  static String categoryPath(String id) => '/shop/category/$id';

  static String productPath(String id) => '/shop/product/$id';

  static String productReviewsPath(String id) => '/shop/product/$id/reviews';

  static String orderDetailPath(String id) => '/orders/$id';

  static String orderTrackingPath(String id) => '/orders/$id/tracking';

  static String adminUserPath(String id) => '/admin/users/$id';
}
