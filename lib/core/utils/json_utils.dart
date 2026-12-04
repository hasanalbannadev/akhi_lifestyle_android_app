// Tolerant JSON readers. The backend may send numbers as strings (Decimal).

double asDouble(dynamic v, [double d = 0]) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? d;
  return d;
}

double? asDoubleOrNull(dynamic v) {
  if (v == null) return null;
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v);
  return null;
}

int asInt(dynamic v, [int d = 0]) {
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v) ?? double.tryParse(v)?.toInt() ?? d;
  return d;
}

int? asIntOrNull(dynamic v) {
  if (v == null) return null;
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v);
  return null;
}

String asStr(dynamic v, [String d = '']) => v == null ? d : v.toString();

String? asStrOrNull(dynamic v) => v == null ? null : v.toString();

bool asBool(dynamic v, [bool d = false]) {
  if (v is bool) return v;
  if (v is num) return v != 0;
  return d;
}

Map<String, dynamic> asMap(dynamic v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

List<Map<String, dynamic>> asMapList(dynamic v) => v is List
    ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
    : <Map<String, dynamic>>[];

List<String> asStrList(dynamic v) =>
    v is List ? v.map((e) => e.toString()).toList() : <String>[];
