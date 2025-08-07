import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String title;
  final String slug;
  final String description;
  final String icon;

  const Category({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.icon,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, title, slug, description, icon];
}
