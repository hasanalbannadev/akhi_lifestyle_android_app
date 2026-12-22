<div align="center">

<img src="docs/screens/00_brand_header.png" alt="Akhi Lifestyle" width="100%"/>

# Akhi Lifestyle — Android App

**Shop Smart… Live Stylish…**
A native Android storefront (Flutter) for [akhilifestyle.com](https://akhilifestyle.com),
built on the same FastAPI backend as the website — same login, same cart, same orders.

<p><img src="https://img.shields.io/badge/Flutter-3.24+-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.24+"/> <img src="https://img.shields.io/badge/Dart-3-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart 3"/> <img src="https://img.shields.io/badge/State-Riverpod-00B0FF?style=for-the-badge" alt="State Riverpod"/> <img src="https://img.shields.io/badge/Routing-go_router-6750A4?style=for-the-badge" alt="Routing go_router"/> <img src="https://img.shields.io/badge/HTTP-Dio-E91E63?style=for-the-badge" alt="HTTP Dio"/> <img src="https://img.shields.io/badge/UI-Material_3-6750A4?style=for-the-badge&logo=materialdesign&logoColor=white" alt="UI Material_3"/></p>
<p><img src="https://img.shields.io/badge/Backend-FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white" alt="Backend FastAPI"/> <img src="https://img.shields.io/badge/Login-OTP-FF6F00?style=for-the-badge" alt="Login OTP"/> <img src="https://img.shields.io/badge/Payment-COD-2E7D32?style=for-the-badge" alt="Payment COD"/> <img src="https://img.shields.io/badge/Notifications-Local-F57C00?style=for-the-badge&logo=android&logoColor=white" alt="Notifications Local"/> <img src="https://img.shields.io/badge/Storage-Secure_Keystore-455A64?style=for-the-badge" alt="Storage Secure_Keystore"/> <img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Platform Android"/></p>

</div>

---

## Contents
1. [Highlights](#highlights)
2. [Screens](#screens)
3. [Getting started](#getting-started)
4. [Configuration](#configuration)
5. [Architecture](#architecture)
6. [Local notifications](#local-notifications)
7. [Design system](#design-system)
8. [Backend API map](#backend-api-map)
9. [Testing](#testing)
10. [Differences from the design](#differences-from-the-design)
11. [Roadmap](#roadmap)

## Highlights
- **Stays logged in** — one OTP login lasts as long as the server token (1 year on this deployment). The token lives in the Android keystore; only a real `401` from the server logs the user out. Going offline or a server error never does: the last known customer is remembered and the app opens logged in.
- **Feature parity with the website** — browse, search, wishlist, cart, coupons, checkout (COD, SSLCommerz, bKash/Nagad manual payment), order tracking, returns & refunds, reviews with photos, saved addresses, support chat (edit your own messages with a long-press), the live promo/coupon pop-up on Home, and the shop's minimum order amount. Home banners follow the website exactly: admin hero banners as pictures (a fixed-height box the picture is scaled to, no text overlay), Promo and Offer banners below the products, and admin links like `/category/bags` open the matching app screen. Also from the website: product share, return-policy section, shop-sent product cards and category cards in the chat, and About / Contact / Privacy / Terms / Return-policy as native screens (text copied from the website, no WebView).
- **Same login flow as the web** — mobile number → 6-digit OTP, no passwords. Guests can browse and keep a cart (`X-Cart-Token`); protected screens send you to login and bring you back.
- **Order, return and chat updates as local notifications** — the app diffs the API against the last known state and notifies the customer ("Your order #AL123456 is shipped!").
- **Pixel-matched UI** — built from the 18-screen design in [`docs/ui_reference.png`](docs/ui_reference.png): colours sampled from the UI-kit screen, Inter + Poppins typography.
- **Clean architecture per feature** — `data / domain / presentation`, Riverpod for state, every file kept **under 150 lines**.

## Screens
Screenshots taken on a real Android phone while the app was running against the live API. Personal details (phone number and street address) are blurred.

| | | |
|:--:|:--:|:--:|
| <img src="docs/screens/01_splash.jpg" width="230"/><br/>**1 · Splash** | <img src="docs/screens/02_onboarding.jpg" width="230"/><br/>**2 · Onboarding** | <img src="docs/screens/03_home.jpg" width="230"/><br/>**3 · Home** |
| <img src="docs/screens/04_home_loading.jpg" width="230"/><br/>**4 · Home (loading)** | <img src="docs/screens/05_home_new_arrivals.jpg" width="230"/><br/>**5 · Home · New Arrivals** | <img src="docs/screens/06_side_menu.jpg" width="230"/><br/>**6 · Side menu** |
| <img src="docs/screens/07_categories.jpg" width="230"/><br/>**7 · Categories** | <img src="docs/screens/08_all_products.jpg" width="230"/><br/>**8 · All products** | <img src="docs/screens/09_product_details.jpg" width="230"/><br/>**9 · Product details** |
| <img src="docs/screens/10_return_policy.jpg" width="230"/><br/>**10 · Return policy & related** | <img src="docs/screens/11_wishlist.jpg" width="230"/><br/>**11 · Wishlist** | <img src="docs/screens/12_checkout.jpg" width="230"/><br/>**12 · Checkout & payment** |
| <img src="docs/screens/13_checkout_address.jpg" width="230"/><br/>**13 · Address picker** | <img src="docs/screens/14_live_chat.jpg" width="230"/><br/>**14 · Live chat** | <img src="docs/screens/15_notifications.jpg" width="230"/><br/>**15 · Notifications** |
| <img src="docs/screens/16_profile_guest.jpg" width="230"/><br/>**16 · Profile (guest)** | <img src="docs/screens/17_profile.jpg" width="230"/><br/>**17 · Profile** | <img src="docs/screens/18_logout.jpg" width="230"/><br/>**18 · Logout dialog** |

### Where each screen lives

| # | Screen | Route | Code |
|:-:|---|---|---|
| 1 | Splash | `/splash` | `features/splash` |
| 2 | Onboarding | `/onboarding` | `features/onboarding` |
| 3 | Login / OTP | `/login`, `/otp` | `features/auth` |
| 4 | Home (+ ☰ drawer) | `/home` | `features/home` |
| 5 | Search | `/search` | `features/catalog` |
| 6 | Categories / Shop | `/categories`, `/shop` | `features/catalog` |
| 7 | Product details | `/product/:slug` | `features/product`, `features/reviews` |
| 8 | Cart | `/cart` | `features/cart` |
| 9 | Checkout & payment | `/checkout`, `/pay-web` | `features/checkout`, `features/payments` |
| 10 | Order success | `/order-success/:no` | `features/checkout` |
| 11 | Orders & tracking | `/orders`, `/order/:no`, `/track` | `features/orders` |
| 12 | Profile (+ edit, settings) | `/profile`, `/edit-profile`, `/settings` | `features/account` |
| 13 | Notifications | `/notifications` | `features/notifications` |
| 14 | Address book | `/addresses`, `/address-form` | `features/account` |
| 15 | Support (+ live chat) | `/support`, `/support-chat` | `features/support` |
| 16 | Wishlist | `/wishlist` | `features/wishlist` |
| 17 | Return & refund | `/returns`, `/return-request/:no` | `features/returns` |
| 18 | UI kit | — | `core/theme`, `core/widgets` |

## Getting started

**Requirements:** Flutter 3.24 or newer, Android SDK, a phone or emulator (Android 6.0+).

```bash
git clone <this repo> && cd akhi_lifestyle

# android/ is included (minSdk 23, desugaring, icon, splash, name, manifest) - just run:
flutter pub get
flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1
```

> The app targets **Android**. Running it in Chrome is not supported (CORS, WebView, background tasks and notifications are mobile-only).

App name **Akhi Lifestyle**, launcher icon (adaptive + round) and native splash are generated from `assets/images/logo.png` and already wired in `android/`.
Full instructions, release build and troubleshooting: [`docs/ANDROID_SETUP.md`](docs/ANDROID_SETUP.md).
বাংলা গাইড: [`docs/README.bn.md`](docs/README.bn.md).

## Configuration
Everything is passed with `--dart-define` (see `lib/core/config/app_config.dart`).

| Key | Default | Purpose |
|---|---|---|
| `API_URL` | `https://api.akhilifestyle.com/api/v1` | REST base URL. The part before `/api/v1` is used to load `/uploads` images |
| `SITE_URL` | `https://akhilifestyle.com` | Privacy, Terms, About pages opened from Settings |
| `SHOP_PHONE` | *(from `/shop/info`)* | "Call Us" button |
| `SHOP_WHATSAPP` | *(from `/shop/info`)* | "WhatsApp Us" button |
| `SHOP_MESSENGER` | *(from `/shop/info`)* | "Chat on Messenger" button |

## Branding
| Item | Where |
|---|---|
| Source logo | `assets/images/logo.png` (square) · `assets/images/logo_circle.png` (circular cut-out used by the Flutter splash) |
| Launcher icon | `android/app/src/main/res/mipmap-*` (legacy, round and adaptive; background `#E62A78`) |
| Native splash | `drawable/launch_background.xml` (Android 5–11) and `values-v31` styles (Android 12+) — brand pink with the logo, then the Flutter splash continues seamlessly |
| App name | `android:label="Akhi Lifestyle"` in the manifest and `AppConfig.shopName` |
| Play Store icon | `branding/play_store_icon_512.png` |

## Architecture

```
lib/
├── main.dart · app.dart          # bootstrap, MaterialApp.router, notification wiring
(android/ · branding/ · docs/ · test/)
├── core/
│   ├── config/                   # AppConfig (dart-define)
│   ├── network/                  # Dio client, auth + cart-token interceptor, ApiException
│   ├── storage/                  # secure token store, guest cart token
│   ├── router/                   # routes.dart (paths + helpers), app_router.dart (go_router)
│   ├── theme/                    # AppColors, AppTheme (Material 3)
│   ├── constants/                # districts, status labels (AppStrings)
│   ├── utils/                    # money/phone/date format, tolerant JSON, image URL fix-up
│   └── widgets/                  # AppButton, AppTextField, StatusChip, PriceTag, AppLogo …
└── features/<feature>/
    ├── domain/    entities/ + repositories/ (interfaces)
    ├── data/      models/ (extend entities, fromJson) + repositories/ (Dio)
    └── presentation/  providers/ (Riverpod) + screens/ + widgets/
```

Rules the code follows
- **Riverpod** only (`AsyncNotifier`, `Notifier`, `FutureProvider.family`, `StateProvider`) — no code generation.
- **Layering:** presentation → domain ← data. Screens never touch Dio; they read providers.
- **Small files:** every Dart file is under 150 lines; screens are composed from small widgets.
- **Tolerant parsing:** the backend may send decimals as strings; all models go through `core/utils/json_utils.dart`.
- **Navigation:** `go_router` with a `StatefulShellRoute` for the 5-tab bottom bar and a single auth redirect driven by `Routes.protected`.

## Local notifications
The customer gets a notification when an order, return or support reply changes.

1. `NotificationChecker` reads `/orders`, `/returns` and `/me/support/unread` and compares them with a snapshot stored in `SharedPreferences`.
2. The first successful read only seeds the snapshot (no flood of old updates).
3. Any change fires a local notification, e.g. *"Your order #AL123456 is shipped!"*. Tapping it opens the matching screen.
4. **Foreground:** checked every 60 s and on resume. **App closed:** not covered — that needs push (FCM) support on the backend. `BackgroundTasks` is the hook where it can be added.
5. Settings → *Notifications* toggles it on or off.

Need instant push while the app is closed? Add Firebase Cloud Messaging and a device-token endpoint on the backend; the checker can stay as a fallback.

## Design system
Colours were sampled from the UI-kit screen of the reference.

| Token | Hex | Use |
|---|---|---|
| `primary` | `#E62A78` | buttons, links, selected tab |
| `kit[0]` | `#C40842` | active tab underline |
| `kit[1]` · `kit[2]` | `#F63E8D` · `#F93D94` | accents |
| `primarySoft` | `#FCCDE7` | chips, avatar backgrounds |
| `pinkBg` | `#FDE9F6` | soft section backgrounds |
| `ink` | `#1C1628` | body and headings |
| Status chips | warning `#E8561B` on `#FEECC1` · info `#26478F` on `#D3E7F8` · success `#2D7A33` on `#D4FCCB` | Pending · Shipped · Delivered |

Typography: **Poppins** (titles, prices, buttons) and **Inter** (body), loaded through `google_fonts`.
Buttons: *Primary* (pink gradient), *Secondary* (outlined pink) and *Neutral* (white, dark text) — all in `core/widgets/app_button.dart`.

## Backend API map
Base URL `…/api/v1`. Bearer token for logged-in calls; `X-Cart-Token` for the guest cart.

| Area | Endpoints |
|---|---|
| Auth | `POST /auth/otp/send` · `POST /auth/otp/verify` · `GET/PATCH /me` |
| Catalog | `GET /categories` · `/products` · `/products/:slug` · `/products/:slug/related` · `/products/best-sellers` · `/products/new` · `/search/suggest` · `/banners` · `/offers` |
| Cart | `GET/DELETE /cart` · `POST/PUT/DELETE /cart/items` · `GET /cart/summary` · `POST /coupons/validate` · `GET /coupons/popup` (home pop-up) |
| Checkout | `POST /orders` · `GET /payment/options` · `GET /delivery/zones` · `GET /shop/info` (minimum order) · `POST /payment/sslcommerz/init` · `POST /payment/manual` |
| Orders | `GET /orders` · `/orders/:no` · `/orders/:no/invoice` · `/orders/track` · `POST /orders/:no/cancel` · `/orders/:no/reorder` |
| Account | `/me/addresses` (CRUD + default) · `/me/reviews` · `/wishlist` (+ move to cart) · `/payment/history` |
| Returns | `GET /returns` · `POST /orders/:no/return` · `POST /returns/:id/cancel` |
| Support | `GET/POST /me/support` · `PUT /me/support/:id` (edit own message) · `POST /me/support/photo` · `GET /me/support/unread` · `GET /shop/info` |

The contract was checked against the FastAPI backend source (`shop_backend`): request bodies, colour variants (`color_id`), per-method free delivery (`free_by_method`), cancel *requests*, return statuses and the SSLCommerz redirect (`/order/:no?paid=0|1`).

## Testing
```bash
flutter test            # unit + widget tests
flutter test --coverage
flutter analyze
```
- **Unit:** formatting, phone validation, tolerant JSON, image URLs, route helpers, API models, order rules, notification texts, shop state.
- **Widget:** buttons, status chips, price tag, logo, onboarding page, order card and timeline, payment logos, and the login screen flow (with a fake auth notifier).

See [`test/README.md`](test/README.md). A static checker (≤150 lines per file, import and bracket checks) was used while writing the code.

> **Heads-up:** the code was authored without a Flutter SDK in the environment, so it has been checked statically but **not compiled or run** yet. Run `flutter analyze` and `flutter test` first; fix any small findings, then test the flows below on a device:
> login (OTP) → add to cart → checkout (COD) → order success → order list → notification on status change.

## Differences from the design
| Design | App | Why |
|---|---|---|
| "Select Size" (S/M/L/XL) | colour chips | the backend has colour variants only; sizes would not reach the order. Add a size field to the API and it can be added here |
| Profile menu with 7 rows | same 7 rows; Notifications, My Reviews, Offers, Track Order live in the ☰ drawer | keeps website features without changing the design |
| Support with 3 buttons | + "Live Chat" | the website has live chat |
| Onboarding "Skip" | opens Home as a guest (the intro shows on first launch only; Android backup is disabled so a reinstall shows it again) | guests can browse like on the website |
| Shipped chip is green on *Orders*, blue in *UI kit* | follows the UI kit (blue) | the design contradicts itself |

Photos and illustrations (onboarding, home banner fallback, support agent, return box) were cut from the reference image and are low resolution. Replace these files with originals — no code change needed:
`assets/images/onboarding_1.png` · `home_banner_model.png` · `support_agent.png` · `return_box.png`.

## Roadmap
- Firebase Cloud Messaging for instant push
- Product size variants (needs backend field)
- Bundled fonts for fully offline start
- Bangla localisation (labels are centralised in `core/constants/app_strings.dart`)
- Integration tests on a device (`integration_test`)
