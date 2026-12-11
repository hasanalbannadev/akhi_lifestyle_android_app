import 'package:flutter/material.dart';

class PageParagraph extends StatelessWidget {
  const PageParagraph(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(text, style: const TextStyle(fontSize: 15, height: 1.75)),
      );
}

class PageHeading extends StatelessWidget {
  const PageHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 10),
        child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      );
}

class PageBullets extends StatelessWidget {
  const PageBullets(this.items, {super.key});

  final List<String> items;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final t in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8, left: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Text('•  ', style: TextStyle(fontSize: 15, height: 1.75)),
                ),
                Expanded(child: Text(t, style: const TextStyle(fontSize: 15, height: 1.75))),
              ]),
            ),
        ],
      );
}
