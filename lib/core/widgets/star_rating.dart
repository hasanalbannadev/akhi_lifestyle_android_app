import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  const StarRating(this.rating, {super.key, this.size = 14});

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (i) {
          final icon = rating >= i + 1
              ? Icons.star_rounded
              : rating >= i + .5
                  ? Icons.star_half_rounded
                  : Icons.star_outline_rounded;
          return Icon(icon, size: size, color: const Color(0xFFF5A623));
        }),
      );
}
