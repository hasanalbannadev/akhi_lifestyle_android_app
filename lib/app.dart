import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/router/app_router.dart';
import 'package:akhi_lifestyle/core/theme/app_theme.dart';
import 'package:akhi_lifestyle/features/notifications/data/notification_service.dart';
import 'package:akhi_lifestyle/features/notifications/presentation/providers/notification_watcher_provider.dart';

class AkhiApp extends ConsumerStatefulWidget {
  const AkhiApp({super.key});

  @override
  ConsumerState<AkhiApp> createState() => _AkhiAppState();
}

class _AkhiAppState extends ConsumerState<AkhiApp> {
  @override
  void initState() {
    super.initState();
    // Tapping a local notification opens the matching screen.
    NotificationService.instance.init(
      onTap: (payload) => WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.read(routerProvider).push(payload),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(notificationWatcherProvider); // order / return / chat alerts
    return MaterialApp.router(
      title: AppConfig.shopName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
