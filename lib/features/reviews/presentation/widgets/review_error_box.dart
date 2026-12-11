import 'package:flutter/material.dart';

/// Inline API error shown inside the review sheet (visible above the keyboard).
class ReviewErrorBox extends StatelessWidget {
  const ReviewErrorBox(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFEECC1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(children: [
          const Icon(Icons.info_outline_rounded, size: 18, color: Color(0xFFE8561B)),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Color(0xFF7A3510), fontSize: 13))),
        ]),
      );
}
