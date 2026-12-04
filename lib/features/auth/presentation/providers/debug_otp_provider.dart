import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dev-only: the code returned by the backend (debug_code), shown as a hint.
final debugOtpProvider = StateProvider<String?>((ref) => null);
