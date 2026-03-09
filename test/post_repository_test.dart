import 'package:estudo_flutter/core/errors/failures.dart';
import 'package:estudo_flutter/data/models/post_model.dart';
import 'package:estudo_flutter/data/repositories/post_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/post_remote_datasource_mock.dart';

void main() {
  group('PostRepositoryImpl', () {
    late PostRepositoryImpl repository;
    late MockPostRemoteDataSource mockRemote;

    setUp(() {
      mockRemote = MockPostRemoteDataSource();
      repository = PostRepositoryImpl(remoteDataSource: mockRemote);
    });

    group('getPostsPage', () {
      test('retorna lista de posts quando API responde com sucesso', () async {
        final models = [
          const PostModel(id: 1, title: 'Título 1', body: 'Corpo 1'),
          const PostModel(id: 2, title: 'Título 2', body: 'Corpo 2'),
        ];
        mockRemote.fetchPostsResult = models;

        final (entities, failure) = await repository.getPostsPage(1);

        expect(failure, isNull);
        expect(entities, isNotNull);
        expect(entities!.length, 2);
        expect(entities[0].id, 1);
        expect(entities[0].title, 'Título 1');
        expect(entities[0].body, 'Corpo 1');
        expect(entities[1].id, 2);
      });

      test('retorna lista vazia quando API retorna vazio', () async {
        mockRemote.fetchPostsResult = [];

        final (entities, failure) = await repository.getPostsPage(1);

        expect(failure, isNull);
        expect(entities, isEmpty);
      });

      test('retorna Failure quando datasource lança exceção', () async {
        mockRemote.fetchPostsThrow = Exception('Erro de rede');

        final (entities, failure) = await repository.getPostsPage(1);

        expect(entities, isNull);
        expect(failure, isA<DataFailure>());
        expect(failure?.message, contains('Erro'));
      });
    });

    group('createPost', () {
      test('retorna post criado quando API responde com sucesso', () async {
        const created = PostModel(id: 101, title: 'Novo', body: 'Conteúdo');
        mockRemote.createPostResult = created;

        final (post, failure) = await repository.createPost(
          title: 'Novo',
          body: 'Conteúdo',
        );

        expect(failure, isNull);
        expect(post, isNotNull);
        expect(post!.id, 101);
        expect(post.title, 'Novo');
        expect(post.body, 'Conteúdo');
        expect(mockRemote.createPostCalledWith, isNotNull);
        expect(mockRemote.createPostCalledWith!.$1, 'Novo');
        expect(mockRemote.createPostCalledWith!.$2, 'Conteúdo');
      });

      test('retorna Failure quando createPost lança exceção', () async {
        mockRemote.createPostThrow = Exception('Timeout');

        final (post, failure) = await repository.createPost(
          title: 'T',
          body: 'B',
        );

        expect(post, isNull);
        expect(failure, isA<DataFailure>());
      });
    });
  });
}
