# Flutter GoRouter Sample App

A complete Flutter project demonstrating GoRouter for both **web** and **mobile**, with 30+ screens, structured route guards, declarative redirects, and a bottom navigation shell.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`

### Install & Run

```bash
# Install dependencies
flutter pub get

# Run on mobile (iOS/Android)
flutter run

# Run on web
flutter run -d chrome

# Run on web with specific port
flutter run -d chrome --web-port=8080

# Build for web
flutter build web

# Build for Android
flutter build apk

# Build for iOS
flutter build ios
```

---

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point
├── router/
│   ├── app_router.dart           # GoRouter configuration
│   ├── route_paths.dart          # All path constants
│   ├── redirect_pipeline.dart    # Guard pipeline runner
│   └── guards/
│       ├── route_guard.dart      # Abstract base class
│       ├── loading_guard.dart    # Splash/loading guard
│       ├── maintenance_guard.dart
│       ├── auth_guard.dart       # Auth protection
│       ├── onboarding_guard.dart
│       └── feature_flag_guard.dart
├── notifiers/
│   ├── auth_notifier.dart
│   ├── app_notifier.dart
│   ├── user_notifier.dart
│   └── feature_notifier.dart
├── features/
│   ├── auth/         (login, register, forgot-password, verify-otp)
│   ├── onboarding/   (step-1, step-2, step-3)
│   ├── home/         (home, notifications, search)
│   ├── shop/         (shop, category, product-detail, reviews)
│   ├── cart/         (cart, checkout, payment, success)
│   ├── orders/       (orders, order-detail, tracking)
│   ├── profile/      (profile, edit, change-password)
│   ├── settings/     (settings, account, notifications, theme)
│   ├── admin/        (dashboard, users, products, orders, reports)
│   ├── support/      (support, chat)
│   └── shell/        (bottom nav shell)
├── theme/
│   └── app_theme.dart
└── widgets/
    ├── splash_page.dart
    ├── not_found_page.dart
    └── placeholder_page.dart
```

---

## 🗺️ Route Map

| Path | Screen |
|------|--------|
| `/splash` | Splash / Loading |
| `/auth/login` | Login |
| `/auth/register` | Register |
| `/auth/forgot-password` | Forgot Password |
| `/auth/verify-otp` | Verify OTP |
| `/onboarding/step-1` | Onboarding Step 1 |
| `/onboarding/step-2` | Onboarding Step 2 |
| `/onboarding/step-3` | Onboarding Step 3 |
| `/home` | Home Dashboard |
| `/home/notifications` | Notifications |
| `/home/search` | Search |
| `/shop` | Shop |
| `/shop/category/:categoryId` | Category |
| `/shop/product/:productId` | Product Detail |
| `/shop/product/:productId/reviews` | Product Reviews |
| `/cart` | Cart |
| `/cart/checkout` | Checkout |
| `/cart/checkout/payment` | Payment |
| `/cart/checkout/success` | Order Success |
| `/orders` | My Orders |
| `/orders/:orderId` | Order Detail |
| `/orders/:orderId/tracking` | Order Tracking |
| `/profile` | Profile |
| `/profile/edit` | Edit Profile |
| `/profile/change-password` | Change Password |
| `/settings` | Settings |
| `/settings/account` | Account Settings |
| `/settings/notifications` | Notification Settings |
| `/settings/theme` | Theme Settings |
| `/admin` | Admin Dashboard |
| `/admin/users` | Manage Users |
| `/admin/users/:userId` | User Detail |
| `/admin/products` | Manage Products |
| `/admin/orders` | Manage Orders |
| `/admin/reports` | Reports |
| `/support` | Support |
| `/support/chat` | Live Chat |

---

## 🔐 Demo Login

| Email | Role |
|-------|------|
| `user@example.com` | Regular user |
| `admin@example.com` | Admin (gets Admin Panel access) |

Password: anything works (simulated auth)

---

## 🧠 Key GoRouter Concepts Demonstrated

1. **Redirect Pipeline** — Structured guard classes that run in priority order
2. **`refreshListenable`** — Router reacts to state changes automatically
3. **`StatefulShellRoute`** — Bottom nav with preserved branch state
4. **Path parameters** — `/orders/:orderId/tracking`
5. **Query parameters** — `/home/search?q=flutter`
6. **`PopScope`** — Blocking browser back on payment page
7. **Named routes** — All routes have names for safe navigation
8. **`go()` vs `push()`** — Used correctly throughout (go for tabs, push for drill-down)
9. **Route-level redirect** — Admin guard at route level
10. **Error handler** — Custom 404 page via `errorBuilder`
