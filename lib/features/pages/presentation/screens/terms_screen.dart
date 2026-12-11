import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_scaffold.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_blocks.dart';

/// Text copied from the website's /terms page.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
        title: 'শর্তাবলি',
        children: [
          PageParagraph(
              'এই ওয়েবসাইটে অর্ডার করার মাধ্যমে আপনি আমাদের শর্তাবলিতে সম্মত হচ্ছেন। পণ্যের দাম ও স্টক যেকোনো সময় পরিবর্তন হতে পারে। ভুল তথ্য দিলে অর্ডার বাতিল হতে পারে।'),
        ],
      );
}
