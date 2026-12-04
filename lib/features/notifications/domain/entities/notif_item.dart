/// One row of the in-app notification list (built from orders / returns).
class NotifItem {
  const NotifItem({
    required this.id,
    required this.text,
    required this.path,
    required this.createdAt,
    required this.isReturn,
    required this.status,
  });

  /// Stable id: 'o-<no>-<status>-<payment_status>' or 'r-<id>-<status>'.
  final String id;
  final String text;

  /// Route to open when tapped.
  final String path;

  /// ISO date string from the backend.
  final String createdAt;
  final bool isReturn;
  final String status;
}
