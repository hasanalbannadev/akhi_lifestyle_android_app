import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_scaffold.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_blocks.dart';

/// Text copied from the website's /return-policy page (7 days, ৳60 / ৳120).
class ReturnPolicyScreen extends StatelessWidget {
  const ReturnPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
        title: 'রিটার্ন ও রিফান্ড পলিসি',
        children: [
          PageBullets([
            'ডেলিভারি পাওয়ার ৭ দিনের মধ্যে পণ্যে সমস্যা থাকলে অ্যাকাউন্টের অর্ডার পেজ থেকে রিটার্ন অনুরোধ করুন।',
            'পণ্য অব্যবহৃত ও আসল অবস্থায় থাকতে হবে।',
            'অনুমোদনের পর রিফান্ড প্রক্রিয়া শুরু হয়।',
            'রিফান্ডের সময় ডেলিভারি চার্জ ও ব্যাংক চার্জ বাদ দিয়ে বাকি সম্পূর্ণ টাকা ফেরত দেওয়া হবে।',
            'ডেলিভারি চার্জ: ঢাকায় ৳৬০, ঢাকার বাইরে ৳১২০ (প্রয়োজনে কুরিয়ারের ওপর নির্ভর করে খরচ কম-বেশি হতে পারে)।',
          ]),
        ],
      );
}
