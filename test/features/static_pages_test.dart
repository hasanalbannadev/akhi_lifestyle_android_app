import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/about_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/contact_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/privacy_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/return_policy_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/terms_screen.dart';
import '../helpers/pump_app.dart';

void main() {
  testWidgets('about page carries the website text', (t) async {
    await pumpApp(t, const AboutScreen());
    expect(find.text('কেন আমরা?'), findsOneWidget);
    expect(find.text('সহজ রিটার্ন ও দ্রুত সাপোর্ট'), findsOneWidget);
  });

  testWidgets('privacy, terms, return policy and contact render', (t) async {
    await pumpApp(t, const PrivacyScreen());
    expect(find.text('তথ্য মুছতে চাইলে'), findsOneWidget);
    await pumpApp(t, const TermsScreen());
    expect(find.textContaining('শর্তাবলিতে সম্মত'), findsOneWidget);
    await pumpApp(t, const ReturnPolicyScreen());
    expect(find.textContaining('৳৬০'), findsOneWidget);
    await pumpApp(t, const ContactScreen());
    expect(find.text('akhilifestyle@gmail.com'), findsOneWidget);
  });
}
