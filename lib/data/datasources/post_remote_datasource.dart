import '../models/post_model.dart';

abstract interface class PostRemoteDataSource {
  Future<List<PostModel>> fetchPostsPage(int page, {int limit = 10});
  Future<PostModel> createPost({required String title, required String body});
}
