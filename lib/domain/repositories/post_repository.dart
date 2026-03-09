import '../entities/post_entity.dart';
import '../../core/errors/failures.dart';

abstract interface class PostRepository {
  Future<(List<PostEntity>?, Failure?)> getPostsPage(int page);
  Future<(PostEntity?, Failure?)> createPost({
    required String title,
    required String body,
  });
  Future<void> cachePosts(List<PostEntity> posts);
}
