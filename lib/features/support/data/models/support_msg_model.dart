import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/support/domain/entities/support_msg.dart';

class SupportMsgModel extends SupportMsg {
  const SupportMsgModel({
    required super.id,
    required super.sender,
    super.text,
    super.images,
    super.edited,
    required super.createdAt,
  });

  factory SupportMsgModel.fromJson(Map<String, dynamic> j) => SupportMsgModel(
        id: asInt(j['id']),
        sender: asStr(j['sender'], 'admin'),
        text: asStrOrNull(j['text']),
        images: asStrList(j['images']),
        edited: asBool(j['edited']),
        createdAt: asStr(j['created_at']),
      );
}
