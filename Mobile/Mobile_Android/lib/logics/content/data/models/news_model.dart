import '../../domain/entities/news.dart';

class NewsModel extends News {
  NewsModel({
    super.id,
    super.title,
    super.summary,
    super.imageUrl,
    super.link,
    super.content,
    super.slug,
    super.thumbnailUrl,
    super.authorId,
    super.isPublished,
    super.publishedAt,
    super.viewsCount,
    super.tags,
    super.authorName,
    super.authorAvatar,
    super.rawMap,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['_id'] ?? json['id'],
      title: json['title'],
      summary: json['summary'] ?? json['excerpt'],
      imageUrl: json['image_url'] ?? json['image'],
      link: json['link'] ?? json['source'],
      content: json['content'],
      slug: json['slug'],
      thumbnailUrl: json['thumbnailUrl'] ?? json['thumbnail_url'],
      authorId: json['authorId'] ?? json['author_id'],
      isPublished: json['isPublished'] ?? json['is_published'],
      publishedAt: json['publishedAt'] != null ? DateTime.tryParse(json['publishedAt'].toString()) : (json['published_at'] != null ? DateTime.tryParse(json['published_at'].toString()) : null),
      viewsCount: json['viewsCount'] ?? json['views_count'],
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      authorName: json['authorName'] ?? json['author_name'],
      authorAvatar: json['authorAvatar'] ?? json['author_avatar'],
      rawMap: json,
    );
  }
}
