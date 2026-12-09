# Akhi Lifestyle — Portfolio summary

Native Android (Flutter) companion to the Akhi Lifestyle e-commerce site (Next.js + FastAPI).

**Highlights**
- 18 screens matched to the design reference; OTP login, guest cart, coupons, checkout with SSLCommerz, orders and returns, wishlist, addresses, support.
- Local notifications for order, return and chat updates (background checks via WorkManager).
- Clean architecture per feature (data / domain / presentation), Riverpod state, go_router with auth redirects, Dio interceptors.
- Small widgets (≤150 lines per file), unit and widget tests.

**Stack:** Flutter 3, Dart 3, Riverpod, go_router, Dio, secure storage, local notifications, WorkManager.
