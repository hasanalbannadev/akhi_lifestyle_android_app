import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.name,
    required super.slug,
    super.parentId,
    super.imageUrl,
    super.sortOrder,
    super.isActive,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> j) => CategoryModel(
        id: asInt(j['id']),
        name: asStr(j['name']),
        slug: asStr(j['slug']),
        parentId: asIntOrNull(j['parent_id']),
        imageUrl: asStrOrNull(j['image_url']),
        sortOrder: asInt(j['sort_order']),
        isActive: asBool(j['is_active'], true),
      );
}
