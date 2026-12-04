import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/payments/data/repositories/payments_repository_impl.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';
import 'package:akhi_lifestyle/features/payments/domain/repositories/payments_repository.dart';

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  (ref) => PaymentsRepositoryImpl(ref.watch(apiClientProvider)),
);

/// Which payment methods the shop accepts (COD, SSLCommerz, bKash/Nagad...).
final paymentOptionsProvider = FutureProvider.autoDispose<PaymentOptions>(
  (ref) => ref.watch(paymentsRepositoryProvider).options(),
);

final paymentHistoryProvider =
    FutureProvider.autoDispose<List<PaymentHistoryRow>>(
  (ref) => ref.watch(paymentsRepositoryProvider).history(),
);
