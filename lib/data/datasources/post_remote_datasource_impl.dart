import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../models/post_model.dart';
import 'post_remote_datasource.dart';

final class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  PostRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<List<PostModel>> fetchPostsPage(int page, {int limit = 10}) async {
    final response = await _dio.get<List<dynamic>>(
      '${ApiConstants.baseUrl}${ApiConstants.postsPath}',
      queryParameters: {'_page': page, '_limit': limit},
    );
    final list = response.data;
    if (list == null) return [];
    return list
        .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<PostModel> createPost({
    required String title,
    required String body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${ApiConstants.baseUrl}${ApiConstants.postsPath}',
      data: {'title': title, 'body': body},
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Resposta vazia ao criar post');
    }
    return PostModel.fromJson(data);
  }
}
