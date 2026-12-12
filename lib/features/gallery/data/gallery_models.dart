import 'package:equatable/equatable.dart';

/// An occasion the greeting cards are grouped by (Ramadan, Eid…).
class GalleryCategory extends Equatable {
  const GalleryCategory({
    required this.id,
    required this.name,
    required this.order,
  });

  factory GalleryCategory.fromJson(Map<String, dynamic> json) =>
      GalleryCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        order: (json['order'] as num?)?.toInt() ?? 0,
      );

  final String id;
  final String name;
  final int order;

  @override
  List<Object?> get props => [id, name, order];
}

/// One greeting card: a small square [thumbnailUrl] for the grid and the
/// full-resolution [imageUrl] that is viewed, saved and shared.
class GreetingCard extends Equatable {
  const GreetingCard({
    required this.id,
    required this.categoryId,
    required this.thumbnailUrl,
    required this.imageUrl,
    required this.createdAt,
    this.premium = false,
  });

  factory GreetingCard.fromJson(Map<String, dynamic> json) => GreetingCard(
    id: json['id'] as String,
    categoryId: json['categoryId'] as String,
    thumbnailUrl: json['thumbnailUrl'] as String,
    imageUrl: json['imageUrl'] as String,
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    premium: json['premium'] == true,
  );

  final String id;
  final String categoryId;
  final String thumbnailUrl;
  final String imageUrl;
  final DateTime createdAt;

  /// A rich artwork (diamond badge): downloading or sharing it asks for one
  /// rewarded ad first (GalleryUnlocks).
  final bool premium;

  @override
  List<Object?> get props => [
    id,
    categoryId,
    thumbnailUrl,
    imageUrl,
    createdAt,
    premium,
  ];
}

/// One page of cards, and whether more come after it.
class CardsPage {
  const CardsPage({required this.items, required this.hasMore});

  final List<GreetingCard> items;
  final bool hasMore;
}

/// Cards can live in the app (`asset:assets/images/gallery/x.webp`, the
/// bundled set) or on a server (`https://...`). The asset path, or null.
String? galleryAssetPath(String url) =>
    url.startsWith('asset:') ? url.substring('asset:'.length) : null;
