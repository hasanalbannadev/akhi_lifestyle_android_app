# Tests

```bash
flutter test                      # everything
flutter test test/core            # pure Dart unit tests (utils, routes)
flutter test test/features        # models, notification text, login screen
flutter test test/widgets         # reusable widgets from the design
flutter test --coverage           # writes coverage/lcov.info
```

| Folder | What it covers |
| --- | --- |
| `test/core` | money / phone / date formatting, tolerant JSON readers, image URL fix-up, route helpers (`safeNext`, `otpPath`, protected screens) |
| `test/features` | API model parsing (product, category, order, cart), order helpers, notification texts, shop state, login screen flow with a fake auth notifier |
| `test/widgets` | `AppButton` variants, `StatusChip` colours, `PriceTag`, `SectionHeader`, `EmptyState`, logo, onboarding page, order card and timeline, success badge, payment logos |

Notes
- Google Fonts never touch the network in tests (`GoogleFonts.config.allowRuntimeFetching = false`);
  a harmless "unable to load font" line may be printed.
- Screens that need real plugins (secure storage, WebView, notifications) are not
  pumped in widget tests; their logic lives in providers / repositories that are
  covered through the pure functions above.
