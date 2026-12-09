/// Price like ৳1,250
String taka(num? n) {
  final v = (n ?? 0).round();
  final s = v.abs().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return '৳${v < 0 ? '-' : ''}$b';
}

int discountPercent(double price, double? compareAt) {
  if (compareAt == null || compareAt <= price) return 0;
  return (((compareAt - price) / compareAt) * 100).round();
}

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// "12 Jul, 2025" or "12 Jul, 2025 · 3:05 PM"
String formatDate(String? iso, {bool withTime = false}) {
  final d = DateTime.tryParse(iso ?? '')?.toLocal();
  if (d == null) return '';
  final date = '${d.day} ${_months[d.month - 1]}, ${d.year}';
  if (!withTime) return date;
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute.toString().padLeft(2, '0');
  return '$date · $h:$m ${d.hour >= 12 ? 'PM' : 'AM'}';
}

/// "2 hours ago" style text.
String timeAgo(String? iso) {
  final d = DateTime.tryParse(iso ?? '')?.toLocal();
  if (d == null) return '';
  final diff = DateTime.now().difference(d);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} hours ago';
  if (diff.inDays < 7) return '${diff.inDays} days ago';
  return formatDate(iso);
}

String normalizePhone(String raw) {
  var p = raw.replaceAll(RegExp(r'[\s-]'), '');
  if (p.startsWith('+88')) p = p.substring(3);
  if (p.startsWith('8801')) p = p.substring(2);
  return p;
}

/// 01XXXXXXXXX / +8801XXXXXXXXX
bool isValidBdPhone(String raw) =>
    RegExp(r'^01[3-9]\d{8}$').hasMatch(normalizePhone(raw));

/// "in_transit" -> "In transit"
String prettify(String? s) {
  if (s == null || s.isEmpty) return '';
  final t = s.replaceAll('_', ' ');
  return t[0].toUpperCase() + t.substring(1);
}

/// "01712345678" -> "+880 1712 345678"
String prettyPhone(String raw) {
  final p = normalizePhone(raw);
  if (p.length != 11) return raw;
  return '+880 ${p.substring(1, 5)} ${p.substring(5)}';
}
