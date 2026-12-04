class Address {
  const Address({
    this.id = 0,
    this.label,
    required this.recipientName,
    required this.phone,
    required this.district,
    this.area,
    required this.addressLine,
    this.isDefault = false,
  });

  final int id; // 0 = not saved yet
  final String? label; // Home / Office
  final String recipientName;
  final String phone;
  final String district;
  final String? area;
  final String addressLine;
  final bool isDefault;

  /// "123 Sweet Home, Dhaka-1205"
  String get oneLine => [addressLine, if (area != null && area!.isNotEmpty) area, district].join(', ');
}
