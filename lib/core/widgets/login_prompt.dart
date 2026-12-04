import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';

/// Shown on screens that need a customer account when the user is a guest.
class LoginPrompt extends StatelessWidget {
  const LoginPrompt({super.key, required this.from, this.message = 'Please login to continue'});

  final String from;
  final String message;

  @override
  Widget build(BuildContext context) => EmptyState(
        icon: Icons.lock_outline_rounded,
        title: message,
        actionLabel: 'Login',
        onAction: () => context.push(Routes.loginFrom(from)),
      );
}
