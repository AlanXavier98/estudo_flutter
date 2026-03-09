import 'package:estudo_flutter/core/errors/failures.dart';
import 'package:estudo_flutter/domain/entities/post_entity.dart';
import 'package:estudo_flutter/domain/repositories/post_repository.dart';

class MockPostRepository implements PostRepository {
  (List<PostEntity>?, Failure?) getPostsPageResult = (null, null);
  (PostEntity?, Failure?) createPostResult = (null, null);

  @override
  Future<(List<PostEntity>?, Failure?)> getPostsPage(int page) async => getPostsPageResult;

  @override
  Future<(PostEntity?, Failure?)> createPost({
    required String title,
    required String body,
  }) async =>
      createPostResult;

  @override
  Future<void> cachePosts(List<PostEntity> posts) async {}
}
