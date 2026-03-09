import '../../domain/entities/post_entity.dart';

final class PostModel {
  const PostModel({
    required this.id,
    required this.title,
    required this.body,
  });

  final int id;
  final String title;
  final String body;

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
      };

  Map<String, dynamic> toCreateJson() => {
        'title': title,
        'body': body,
      };

  PostEntity toEntity() => PostEntity(id: id, title: title, body: body);

  factory PostModel.fromEntity(PostEntity entity) => PostModel(
        id: entity.id,
        title: entity.title,
        body: entity.body,
      );
}
