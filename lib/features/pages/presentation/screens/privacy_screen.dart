import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_scaffold.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_blocks.dart';

/// Text copied from the website's /privacy page.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
        title: 'প্রাইভেসি পলিসি',
        children: [
          PageParagraph(
              'অর্ডার প্রক্রিয়া ও ডেলিভারির জন্য আমরা আপনার নাম, মোবাইল নম্বর ও ঠিকানা সংগ্রহ করি। এই তথ্য তৃতীয় পক্ষকে বিক্রি করা হয় না; শুধু ডেলিভারি ও পেমেন্ট সেবার জন্য প্রয়োজনে কুরিয়ার ও পেমেন্ট গেটওয়ের সাথে শেয়ার করা হতে পারে।'),
          PageHeading('তথ্য মুছতে চাইলে'),
          PageParagraph('আপনার তথ্য মুছতে বা বদলাতে আমাদের সাথে যোগাযোগ করুন।'),
        ],
      );
}
