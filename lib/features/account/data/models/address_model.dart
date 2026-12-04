import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';

class AddressModel extends Address {
  const AddressModel({
    super.id,
    super.label,
    required super.recipientName,
    required super.phone,
    required super.district,
    super.area,
    required super.addressLine,
    super.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> j) => AddressModel(
        id: asInt(j['id']),
        label: asStrOrNull(j['label']),
        recipientName: asStr(j['recipient_name']),
        phone: asStr(j['phone']),
        district: asStr(j['district']),
        area: asStrOrNull(j['area']),
        addressLine: asStr(j['address_line']),
        isDefault: asBool(j['is_default']),
      );

  static Map<String, dynamic> toJson(Address a) => {
        'label': a.label,
        'recipient_name': a.recipientName,
        'phone': a.phone,
        'district': a.district,
        'area': a.area,
        'address_line': a.addressLine,
        'is_default': a.isDefault,
      };
}
