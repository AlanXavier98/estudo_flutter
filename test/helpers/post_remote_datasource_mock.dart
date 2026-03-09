import 'package:estudo_flutter/data/datasources/post_remote_datasource.dart';
import 'package:estudo_flutter/data/models/post_model.dart';

class MockPostRemoteDataSource implements PostRemoteDataSource {
  List<PostModel> fetchPostsResult = [];
  Object? fetchPostsThrow;

  PostModel? createPostResult;
  (String, String)? createPostCalledWith;
  Object? createPostThrow;

  @override
  Future<List<PostModel>> fetchPostsPage(int page, {int limit = 10}) async {
    if (fetchPostsThrow != null) throw fetchPostsThrow!;
    return fetchPostsResult;
  }

  @override
  Future<PostModel> createPost({
    required String title,
    required String body,
  }) async {
    createPostCalledWith = (title, body);
    if (createPostThrow != null) throw createPostThrow!;
    return createPostResult ?? PostModel(id: 0, title: title, body: body);
  }
}
