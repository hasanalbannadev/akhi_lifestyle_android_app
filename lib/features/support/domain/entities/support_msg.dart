class SupportMsg {
  const SupportMsg({
    required this.id,
    required this.sender,
    this.text,
    this.images = const [],
    this.edited = false,
    required this.createdAt,
  });

  final int id;
  final String sender; // customer | admin
  final String? text;
  final List<String> images;
  final bool edited;
  final String createdAt;

  bool get isMine => sender == 'customer';
}
