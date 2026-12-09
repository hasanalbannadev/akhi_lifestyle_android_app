import 'package:akhi_lifestyle/features/support/domain/entities/support_msg.dart';

abstract class SupportRepository {
  Future<List<SupportMsg>> list({int after = 0});
  Future<SupportMsg> send(String text, List<String> images);
  Future<SupportMsg> edit(int id, String text, List<String> images);
  Future<String> uploadPhoto(String filePath);

  /// Shop social/contact links from GET /shop/info.
  Future<Map<String, String>> social();
}
