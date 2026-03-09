import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_datasource.dart';
import '../datasources/post_remote_datasource.dart';
import '../models/post_model.dart';

final class PostRepositoryImpl implements PostRepository {
  PostRepositoryImpl({
    required PostRemoteDataSource remoteDataSource,
    PostLocalDataSource? localDataSource,
  })  : _remote = remoteDataSource,
        _local = localDataSource;

  final PostRemoteDataSource _remote;
  final PostLocalDataSource? _local;

  @override
  Future<(List<PostEntity>?, Failure?)> getPostsPage(int page) async {
    const limit = ApiConstants.postsPageSize;
    try {
      final models = await _remote.fetchPostsPage(page, limit: limit);
      final entities = models.map((m) => m.toEntity()).toList();
      if (page == 1 && _local != null) await _local.cachePosts(models);
      return (entities, null);
    } on DioException catch (e) {
      if (page == 1 && _local != null) {
        final cached = await _local.getCachedPosts();
        if (cached.isNotEmpty) {
          return (cached.map((m) => m.toEntity()).toList(), null);
        }
      }
      return (
        null,
        ServerFailure(message: e.message ?? 'Erro ao buscar posts'),
      );
    } catch (e) {
      if (page == 1 && _local != null) {
        final cached = await _local.getCachedPosts();
        if (cached.isNotEmpty) {
          return (cached.map((m) => m.toEntity()).toList(), null);
        }
      }
      return (
        null,
        DataFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<void> cachePosts(List<PostEntity> posts) async {
    if (_local == null) return;
    final models = posts.map((e) => PostModel.fromEntity(e)).toList();
    await _local.cachePosts(models);
  }

  @override
  Future<(PostEntity?, Failure?)> createPost({
    required String title,
    required String body,
  }) async {
    try {
      final model = await _remote.createPost(title: title, body: body);
      return (model.toEntity(), null);
    } on DioException catch (e) {
      return (
        null,
        ServerFailure(message: e.message ?? 'Erro ao criar post'),
      );
    } catch (e) {
      return (
        null,
        DataFailure(message: e.toString()),
      );
    }
  }
}
