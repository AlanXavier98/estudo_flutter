import 'package:equatable/equatable.dart';

final class PostEntity extends Equatable {
  const PostEntity({
    required this.id,
    required this.title,
    required this.body,
  });

  final int id;
  final String title;
  final String body;

  @override
  List<Object?> get props => [id, title, body];
}
