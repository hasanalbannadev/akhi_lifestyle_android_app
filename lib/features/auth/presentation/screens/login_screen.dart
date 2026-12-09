import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_logo.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/debug_otp_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/widgets/bags_decoration.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.from});

  final String? from;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    final phone = _phone.text.replaceAll(RegExp(r'\s'), '').trim();
    setState(() => _busy = true);
    try {
      final r = await ref.read(authProvider.notifier).sendOtp(phone);
      ref.read(debugOtpProvider.notifier).state = r.debugCode;
      if (mounted) context.push(Routes.otpPath(phone, from: widget.from));
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _form,
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      const AppLogo(size: 76),
                      const SizedBox(height: 28),
                      Text('Login to Your Account',
                          style: GoogleFonts.poppins(
                              fontSize: 17, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      const Text('Enter your mobile number',
                          style: TextStyle(color: AppColors.muted)),
                      const SizedBox(height: 20),
                      AppTextField(
                        controller: _phone,
                        hint: '01XXXXXXXXX',
                        prefixIcon: Icons.smartphone_rounded,
                        keyboardType: TextInputType.phone,
                        maxLength: 16,
                        onSubmitted: (_) => _send(),
                        validator: (v) => isValidBdPhone(v ?? '')
                            ? null
                            : 'Enter a valid mobile number (017XXXXXXXX)',
                      ),
                      const SizedBox(height: 16),
                      AppButton(label: 'Send OTP', onPressed: _send, loading: _busy),
                      const SizedBox(height: 14),
                      const Text.rich(
                        TextSpan(text: 'By continuing, you agree to our\n', children: [
                          TextSpan(
                              text: 'Terms & Conditions',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ]),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11.5, color: AppColors.ink),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const BagsDecoration(),
          ],
        ),
      ),
    );
  }
}
