import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.title,
    required super.slug,
    required super.description,
    required super.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      icon: json['icon']?.toString() ?? '',
    );
  }

  Category toEntity() {
    return Category(
      id: id,
      title: title,
      slug: slug,
      description: description,
      icon: icon,
    );
  }
}
