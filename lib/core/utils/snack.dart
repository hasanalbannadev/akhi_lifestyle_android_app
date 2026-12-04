import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

void showSnack(BuildContext context, String message, {bool error = false}) {
  final m = ScaffoldMessenger.of(context);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(
    content: Text(message),
    backgroundColor: error ? AppColors.danger : AppColors.ink,
    behavior: SnackBarBehavior.floating,
  ));
}

void showError(BuildContext context, Object e) =>
    showSnack(context, errorText(e), error: true);
