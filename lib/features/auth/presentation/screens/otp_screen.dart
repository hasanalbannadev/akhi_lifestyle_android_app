import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/debug_otp_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/widgets/otp_boxes.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key, required this.phone, this.from});

  final String phone;
  final String? from;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _code = TextEditingController();
  Timer? _timer;
  static const _otpSeconds = 180;
  int _left = _otpSeconds;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _left = _otpSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) {
        t.cancel();
      }
      if (mounted) setState(() => _left = _left > 0 ? _left - 1 : 0);
    });
  }

  Future<void> _verify([String? value]) async {
    final code = value ?? _code.text;
    if (code.length != 6 || _busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(authProvider.notifier).verifyOtp(widget.phone, code);
      if (mounted) context.go(Routes.safeNext(widget.from));
    } catch (e) {
      if (mounted) {
        _code.clear();
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resend() async {
    try {
      final r = await ref.read(authProvider.notifier).sendOtp(widget.phone);
      ref.read(debugOtpProvider.notifier).state = r.debugCode;
      if (!mounted) return;
      _startTimer();
      showSnack(context, 'A new code has been sent');
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final debug = ref.watch(debugOtpProvider);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Verify your number',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('We sent a 6 digit code to ${widget.phone}',
                style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 24),
            OtpBoxes(controller: _code, onCompleted: _verify),
            if (debug != null) ...[
              const SizedBox(height: 12),
              Chip(label: Text('Dev code: $debug')),
            ],
            const SizedBox(height: 24),
            AppButton(label: 'Verify', onPressed: _verify, loading: _busy),
            const SizedBox(height: 12),
            Center(
              child: _left > 0
                  ? Text('Resend code in ${_left ~/ 60}:${(_left % 60).toString().padLeft(2, '0')}',
                      style: const TextStyle(color: AppColors.muted))
                  : TextButton(onPressed: _resend, child: const Text('Resend code')),
            ),
            Center(
              child: TextButton(
                onPressed: () => context.pop(),
                child: const Text('Change number'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
