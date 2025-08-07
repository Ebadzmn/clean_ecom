import 'package:clean_e_commarce/domain/entities/category/categoryEntities.dart';
import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String title;
  final String slug;
  final String metaDescription;
  final String description;
  final List<String> photos;
  final List<String> colors;
  final List<String> sizes;
  final List<String> tags;
  final int regularPrice;
  final int currentPrice;
  final int quantity;
  final List<Category> categories;

  const Product({
    required this.id,
    required this.title,
    required this.slug,
    required this.metaDescription,
    required this.description,
    required this.photos,
    required this.colors,
    required this.sizes,
    required this.tags,
    required this.regularPrice,
    required this.currentPrice,
    required this.quantity,
    required this.categories,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        slug,
        metaDescription,
        description,
        photos,
        colors,
        sizes,
        tags,
        regularPrice,
        currentPrice,
        quantity,
        categories,
      ];
}
