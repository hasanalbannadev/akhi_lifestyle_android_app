import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_scaffold.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/page_blocks.dart';
import 'package:akhi_lifestyle/features/pages/presentation/widgets/contact_card.dart';

/// Contact details from the website's /contact page (same site defaults).
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) => const PageScaffold(
        title: 'যোগাযোগ',
        children: [
          PageParagraph('অর্ডার বা পণ্য নিয়ে যেকোনো প্রশ্নে আমাদের জানান।'),
          ContactCard(
              icon: Icons.phone_rounded,
              label: 'ফোন',
              value: '+880 1234 567890',
              uri: 'tel:+8801234567890'),
          ContactCard(
              icon: Icons.mail_rounded,
              label: 'ইমেইল',
              value: 'akhilifestyle@gmail.com',
              uri: 'mailto:akhilifestyle@gmail.com'),
          ContactCard(icon: Icons.place_rounded, label: 'ঠিকানা', value: 'ঢাকা, বাংলাদেশ'),
        ],
      );
}
