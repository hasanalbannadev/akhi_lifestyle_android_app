import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_scaffold.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_blocks.dart';

/// Text copied from the website's /about page.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
        title: 'আমাদের সম্পর্কে',
        children: [
          PageParagraph(
              'Akhi Lifestyle একটি অনলাইন শপ, যেখানে পাবেন ব্যাগ, জুয়েলারি, বিউটি ও আরও অনেক লাইফস্টাইল পণ্য। আমাদের লক্ষ্য সাশ্রয়ী দামে মানসম্মত পণ্য আপনার দরজায় পৌঁছে দেওয়া।'),
          PageHeading('কেন আমরা?'),
          PageBullets([
            'অরিজিনাল ও মানসম্মত পণ্য',
            'সারা বাংলাদেশে ক্যাশ অন ডেলিভারি',
            'সহজ রিটার্ন ও দ্রুত সাপোর্ট',
          ]),
        ],
      );
}
