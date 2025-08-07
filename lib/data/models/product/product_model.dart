import '../../../domain/entities/product/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.slug,
    required super.metaDescription,
    required super.description,
    required super.photos,
    required super.colors,
    required super.sizes,
    required super.tags,
    required super.regularPrice,
    required super.currentPrice,
    required super.quantity,
    required super.categories,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      metaDescription: json['meta_description']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      photos: List<String>.from(json['photos'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
      regularPrice: int.tryParse(json['regular_price']?.toString() ?? '') ?? 0,
      currentPrice: int.tryParse(json['current_price']?.toString() ?? '') ?? 0,
      quantity: int.tryParse(json['quantity']?.toString() ?? '') ?? 0,
      categories: const [],
      // categories: (json['categories'] as List<dynamic>? ?? [])
      //     .map((e) => CategoryModel.fromJson(e).toEntity())
      //     .toList(),
    );
  }
}
