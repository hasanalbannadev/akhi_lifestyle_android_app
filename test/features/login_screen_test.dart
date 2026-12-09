import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/screens/login_screen.dart';

/// Auth notifier that never touches the network or secure storage.
class _FakeAuth extends AuthNotifier {
  final sentTo = <String>[];

  @override
  Future<User?> build() async => null;

  @override
  Future<OtpSent> sendOtp(String phone) async {
    sentTo.add(phone);
    return const OtpSent(sent: true, expiresIn: 300, debugCode: '123456');
  }
}

Future<_FakeAuth> _pumpLogin(WidgetTester tester) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  final fake = _FakeAuth();
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => const LoginScreen(from: '/checkout')),
    GoRoute(path: '/otp', builder: (_, s) => Text('OTP page ${s.uri.queryParameters}')),
  ]);
  await tester.pumpWidget(ProviderScope(
    overrides: [authProvider.overrideWith(() => fake)],
    child: MaterialApp.router(routerConfig: router),
  ));
  await tester.pump();
  return fake;
}

void main() {
  testWidgets('shows the design: title, hint, Send OTP and terms', (tester) async {
    await _pumpLogin(tester);
    expect(find.text('Login to Your Account'), findsOneWidget);
    expect(find.text('Enter your mobile number'), findsOneWidget);
    expect(find.text('01XXXXXXXXX'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
    expect(find.textContaining('Terms & Conditions', findRichText: true), findsOneWidget);
    expect(find.text('Skip for now'), findsNothing);
  });

  testWidgets('an invalid number shows an error and sends nothing', (tester) async {
    final fake = await _pumpLogin(tester);
    await tester.enterText(find.byType(TextField), '12345');
    await tester.tap(find.text('Send OTP'));
    await tester.pump();
    expect(find.textContaining('valid mobile number'), findsOneWidget);
    expect(fake.sentTo, isEmpty);
  });

  testWidgets('a valid number requests an OTP and opens the OTP screen', (tester) async {
    final fake = await _pumpLogin(tester);
    await tester.enterText(find.byType(TextField), '017 1234 5678');
    await tester.tap(find.text('Send OTP'));
    await tester.pumpAndSettle();
    expect(fake.sentTo, ['01712345678']); // spaces removed, like the website
    expect(find.textContaining('OTP page'), findsOneWidget);
    expect(find.textContaining('01712345678'), findsOneWidget);
    expect(find.textContaining('/checkout'), findsOneWidget); // keeps "where to go next"
  });
}
