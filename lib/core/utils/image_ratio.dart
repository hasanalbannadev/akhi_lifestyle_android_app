import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/utils/image_url.dart';

/// width / height of a network picture, so a box can be sized to fit it exactly.
/// Falls back to 2.5 when the picture cannot be read.
final imageRatioProvider = FutureProvider.family<double, String?>((ref, raw) {
  final url = imageUrl(raw);
  if (url == null) return 2.5;
  final done = Completer<double>();
  final stream = CachedNetworkImageProvider(url).resolve(ImageConfiguration.empty);
  late final ImageStreamListener l;
  l = ImageStreamListener((info, _) {
    if (!done.isCompleted) done.complete(info.image.width / info.image.height);
    stream.removeListener(l);
  }, onError: (_, __) {
    if (!done.isCompleted) done.complete(2.5);
    stream.removeListener(l);
  });
  stream.addListener(l);
  return done.future;
});
