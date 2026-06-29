class News {
  final String? id;
  final String? title;
  final String? summary;
  final String? imageUrl;
  final String? link;
  final String? content;
  final String? slug;
  final String? thumbnailUrl;
  final String? authorId;
  final bool? isPublished;
  final DateTime? publishedAt;
  final int? viewsCount;
  final List<String>? tags;
  final String? authorName;
  final String? authorAvatar;
  final Map<String, dynamic> rawMap;

  News({
    this.id,
    this.title,
    this.summary,
    this.imageUrl,
    this.link,
    this.content,
    this.slug,
    this.thumbnailUrl,
    this.authorId,
    this.isPublished,
    this.publishedAt,
    this.viewsCount,
    this.tags,
    this.authorName,
    this.authorAvatar,
    this.rawMap = const {},
  });
}
