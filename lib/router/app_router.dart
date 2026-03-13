// router/app_router.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/admin/pages/admin_dashboard_page.dart';
import '../features/admin/pages/admin_orders_page.dart';
import '../features/admin/pages/admin_products_page.dart';
import '../features/admin/pages/admin_reports_page.dart';
import '../features/admin/pages/admin_user_detail_page.dart';
import '../features/admin/pages/admin_users_page.dart';
import '../features/auth/pages/forgot_password_page.dart';
import '../features/auth/pages/login_page.dart';
import '../features/auth/pages/register_page.dart';
import '../features/auth/pages/verify_otp_page.dart';
import '../features/cart/pages/cart_page.dart';
import '../features/cart/pages/checkout_page.dart';
import '../features/cart/pages/order_success_page.dart';
import '../features/cart/pages/payment_page.dart';
import '../features/home/pages/home_page.dart';
import '../features/home/pages/notifications_page.dart';
import '../features/home/pages/search_page.dart';
import '../features/onboarding/pages/onboarding_step1_page.dart';
import '../features/onboarding/pages/onboarding_step2_page.dart';
import '../features/onboarding/pages/onboarding_step3_page.dart';
import '../features/orders/pages/order_detail_page.dart';
import '../features/orders/pages/order_tracking_page.dart';
import '../features/orders/pages/orders_page.dart';
import '../features/profile/pages/change_password_page.dart';
import '../features/profile/pages/edit_profile_page.dart';
import '../features/profile/pages/profile_page.dart';
import '../features/settings/pages/account_settings_page.dart';
import '../features/settings/pages/notification_settings_page.dart';
import '../features/settings/pages/settings_page.dart';
import '../features/settings/pages/theme_settings_page.dart';
import '../features/shell/app_shell.dart';
import '../features/shop/pages/category_page.dart';
import '../features/shop/pages/product_detail_page.dart';
import '../features/shop/pages/product_reviews_page.dart';
import '../features/shop/pages/shop_page.dart';
import '../features/support/pages/support_chat_page.dart';
import '../features/support/pages/support_page.dart';
import '../notifiers/app_notifier.dart';
import '../notifiers/auth_notifier.dart';
import '../notifiers/feature_notifier.dart';
import '../notifiers/user_notifier.dart';
import '../widgets/not_found_page.dart';
import '../widgets/splash_page.dart';
import 'custom_route_observer.dart';
import 'guards/guards.dart';
import 'guards/route_guard.dart';
import 'redirect_pipeline.dart';
import 'route_listenable.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthNotifier authNotifier;
  final AppNotifier appNotifier;
  final UserNotifier userNotifier;
  final FeatureNotifier featureNotifier;

  AppRouter({
    required this.authNotifier,
    required this.appNotifier,
    required this.userNotifier,
    required this.featureNotifier,
  });

  late final RedirectPipeline _pipeline = RedirectPipeline(
    guards: <RouteGuard>[
      LoadingGuard(appNotifier: appNotifier),
      MaintenanceGuard(appNotifier: appNotifier),
      AuthGuard(
          appNotifier: appNotifier,
          authNotifier: authNotifier,
          userNotifier: userNotifier),
      OnboardingGuard(authNotifier: authNotifier, userNotifier: userNotifier),
      FeatureFlagGuard(authNotifier: authNotifier),
    ],
  );

  late final RouterListenable _routerListenable = RouterListenable(
    authNotifier: authNotifier,
    appNotifier: appNotifier,
    userNotifier: userNotifier,
    featureNotifier: featureNotifier,
  );

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    observers: [CustomRouteObserver()],
    refreshListenable: _routerListenable,
    redirect: (context, state) => _pipeline.run(state.matchedLocation),
    errorBuilder: (context, state) => const NotFoundPage(),
    navigatorKey: _rootNavigatorKey,
    routes: [
      // ── Splash ───────────────────────────────────
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (_, __) => const SplashPage(),
      ),

      // ── Auth ─────────────────────────────────────
      GoRoute(
        path: '/auth',
        redirect: (_, state) => state.fullPath == '/auth/login'
            ? '/auth/login'
            : null, // ← redirect, no builder
        routes: [
          GoRoute(
            path: 'login',
            name: 'login',
            builder: (_, __) => const LoginPage(),
          ),
          GoRoute(
            path: 'register',
            name: 'register',
            builder: (_, __) => const RegisterPage(),
          ),
          GoRoute(
            path: 'forgot-password',
            name: 'forgot-password',
            builder: (_, __) => const ForgotPasswordPage(),
          ),
          GoRoute(
            path: 'verify-otp',
            name: 'verify-otp',
            builder: (_, state) => VerifyOtpPage(
              phone: state.uri.queryParameters['phone'] ?? '',
            ),
          ),
        ],
      ),

      // ── Onboarding ───────────────────────────────
      // ── Onboarding ───────────────────────────────
      GoRoute(
        path: '/onboarding',
        redirect: (_, state) => state.fullPath == '/onboarding/step-1'
            ? '/onboarding/step-1'
            : null,
        routes: [
          GoRoute(
            path: 'step-1',
            name: 'onboarding-step-1',
            builder: (_, __) => const OnboardingStep1Page(),
          ),
          GoRoute(
            path: 'step-2',
            name: 'onboarding-step-2',
            builder: (_, __) => const OnboardingStep2Page(),
          ),
          GoRoute(
            path: 'step-3',
            name: 'onboarding-step-3',
            builder: (_, __) => const OnboardingStep3Page(),
          ),
        ],
      ),

      // ── Shell (Bottom Nav) ───────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          // Branch 1: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (_, __) => const HomePage(),
                routes: [
                  GoRoute(
                    path: 'notifications',
                    name: 'notifications',
                    builder: (_, __) => const NotificationsPage(),
                  ),
                  GoRoute(
                    path: 'search',
                    name: 'search',
                    builder: (_, state) => SearchPage(
                      query: state.uri.queryParameters['q'],
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Branch 2: Shop
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/shop',
                name: 'shop',
                builder: (_, __) => const ShopPage(),
                routes: [
                  GoRoute(
                    path: 'category/:categoryId',
                    name: 'shop-category',
                    builder: (_, state) => CategoryPage(
                      categoryId: state.pathParameters['categoryId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'product/:productId',
                    name: 'product-detail',
                    builder: (_, state) => ProductDetailPage(
                      productId: state.pathParameters['productId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'reviews',
                        name: 'product-reviews',
                        builder: (_, state) => ProductReviewsPage(
                          productId: state.pathParameters['productId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Branch 3: Orders
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/orders',
                name: 'orders',
                builder: (_, __) => const OrdersPage(),
                routes: [
                  GoRoute(
                    path: ':orderId',
                    name: 'order-detail',
                    builder: (_, state) => OrderDetailPage(
                      orderId: state.pathParameters['orderId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'tracking',
                        name: 'order-tracking',
                        builder: (_, state) => OrderTrackingPage(
                          orderId: state.pathParameters['orderId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Branch 4: Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (_, __) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    name: 'edit-profile',
                    builder: (_, __) => const EditProfilePage(),
                  ),
                  GoRoute(
                    path: 'change-password',
                    name: 'change-password',
                    builder: (_, __) => const ChangePasswordPage(),
                  ),
                  // ── Settings ─────────────────────────────────
                  GoRoute(
                    path: 'settings',
                    name: 'settings',
                    builder: (_, __) => const SettingsPage(),
                    routes: [
                      GoRoute(
                        path: 'account',
                        name: 'settings-account',
                        builder: (_, __) => const AccountSettingsPage(),
                      ),
                      GoRoute(
                        path: 'notifications',
                        name: 'settings-notifications',
                        builder: (_, __) => const NotificationSettingsPage(),
                      ),
                      GoRoute(
                        path: 'theme',
                        name: 'settings-theme',
                        builder: (_, __) => const ThemeSettingsPage(),
                      ),
                    ],
                  ),
                  // ── Support ──────────────────────────────────
                  GoRoute(
                    path: 'support',
                    name: 'support',
                    builder: (_, __) => const SupportPage(),
                    routes: [
                      GoRoute(
                        path: 'chat',
                        name: 'support-chat',
                        builder: (_, __) => const SupportChatPage(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // ── Cart / Checkout (full-screen, outside shell) ──
      GoRoute(
        path: '/cart',
        name: 'cart',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const CartPage(),
        routes: [
          GoRoute(
            path: 'checkout',
            name: 'checkout',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (_, __) => const CheckoutPage(),
            routes: [
              GoRoute(
                path: 'payment',
                name: 'payment',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (_, __) => const PaymentPage(),
              ),
              GoRoute(
                path: 'success',
                name: 'order-success',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (_, state) => OrderSuccessPage(
                  orderId: state.uri.queryParameters['orderId'] ?? '',
                ),
              ),
            ],
          ),
        ],
      ),

      // ── Admin ─────────────────────────────────────
      GoRoute(
        path: '/admin',
        name: 'admin-dashboard',
        builder: (_, __) => const AdminDashboardPage(),
        routes: [
          GoRoute(
            path: 'users',
            name: 'admin-users',
            builder: (_, __) => const AdminUsersPage(),
            routes: [
              GoRoute(
                path: ':userId',
                name: 'admin-user-detail',
                builder: (_, state) => AdminUserDetailPage(
                  userId: state.pathParameters['userId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'products',
            name: 'admin-products',
            builder: (_, __) => const AdminProductsPage(),
          ),
          GoRoute(
            path: 'orders',
            name: 'admin-orders',
            builder: (_, __) => const AdminOrdersPage(),
          ),
          GoRoute(
            path: 'reports',
            name: 'admin-reports',
            builder: (_, __) => const AdminReportsPage(),
          ),
        ],
      ),

      // ── 404 ──────────────────────────────────────
      GoRoute(
        path: '/404',
        name: 'not-found',
        builder: (_, __) => const NotFoundPage(),
      ),
    ],
  );
}
