import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Wraps [child] in a MaterialApp so widgets get Theme / Directionality /
/// MediaQuery. Google Fonts must not hit the network inside tests.
Future<void> pumpApp(WidgetTester tester, Widget child) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: Center(child: child))));
}
