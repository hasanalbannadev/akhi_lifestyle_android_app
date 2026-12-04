import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/photo_picker.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/reviews/domain/entities/my_review.dart';
import 'package:akhi_lifestyle/features/reviews/presentation/providers/reviews_provider.dart';

/// Opens the write / edit review bottom sheet.
Future<void> showReviewForm(
  BuildContext context, {
  required String slug,
  String? productName,
  MyReview? existing,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: _ReviewForm(slug: slug, productName: productName, existing: existing),
      ),
    );

class _ReviewForm extends ConsumerStatefulWidget {
  const _ReviewForm({required this.slug, this.productName, this.existing});

  final String slug;
  final String? productName;
  final MyReview? existing;

  @override
  ConsumerState<_ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends ConsumerState<_ReviewForm> {
  late int _rating = widget.existing?.rating ?? 5;
  late final _comment = TextEditingController(text: widget.existing?.comment ?? '');
  late final List<String> _photos = [...?widget.existing?.images];
  bool _busy = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _addPhoto() async {
    final path = await pickPhoto();
    if (path == null) return;
    setState(() => _busy = true);
    try {
      final url = await ref.read(reviewsRepositoryProvider).uploadPhoto(path);
      if (mounted) setState(() => _photos.add(url));
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _submit() async {
    setState(() => _busy = true);
    final repo = ref.read(reviewsRepositoryProvider);
    try {
      final text = _comment.text.trim();
      if (widget.existing != null) {
        await repo.edit(widget.slug, _rating, text, _photos);
      } else {
        await repo.add(widget.slug, _rating, text, _photos);
      }
      ref..invalidate(productReviewsProvider(widget.slug))..invalidate(myReviewsProvider);
      if (!mounted) return;
      Navigator.pop(context);
      showSnack(context, 'Thanks for your review!');
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.existing == null ? 'Write a review' : 'Edit your review',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            if (widget.productName != null)
              Text(widget.productName!, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 12),
            Row(
              children: [
                for (var i = 1; i <= 5; i++)
                  IconButton(
                    onPressed: () => setState(() => _rating = i),
                    icon: Icon(i <= _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                        size: 34, color: const Color(0xFFF5A623)),
                  ),
              ],
            ),
            AppTextField(controller: _comment, hint: 'Share your experience', maxLines: 4, maxLength: 1000),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final u in _photos)
                  Stack(children: [
                    SizedBox(width: 64, height: 64, child: AppImage(u, radius: 8)),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: GestureDetector(
                        onTap: () => setState(() => _photos.remove(u)),
                        child: const CircleAvatar(radius: 10, backgroundColor: Colors.black54,
                            child: Icon(Icons.close, size: 12, color: Colors.white)),
                      ),
                    ),
                  ]),
                if (_photos.length < 4)
                  InkWell(
                    onTap: _busy ? null : _addPhoto,
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.blush,
                        border: Border.all(color: AppColors.line),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            AppButton(label: 'Submit', loading: _busy, onPressed: _submit),
          ],
        ),
      );
}
