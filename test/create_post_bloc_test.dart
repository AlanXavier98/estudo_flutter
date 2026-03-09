import 'package:bloc_test/bloc_test.dart';
import 'package:estudo_flutter/core/errors/failures.dart';
import 'package:estudo_flutter/domain/entities/post_entity.dart';
import 'package:estudo_flutter/presentation/create_post/bloc/create_post_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/post_repository_mock.dart';

void main() {
  group('CreatePostBloc', () {
    late CreatePostBloc bloc;
    late MockPostRepository mockRepository;

    setUp(() {
      mockRepository = MockPostRepository();
      bloc = CreatePostBloc(postRepository: mockRepository);
    });

    tearDown(() => bloc.close());

    group('validação', () {
      blocTest<CreatePostBloc, CreatePostState>(
        'emite CreatePostValidationError quando título vazio',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostSubmitted(title: '', body: 'Corpo')),
        expect: () => [
          const CreatePostValidationError(
            errors: ['Título é obrigatório'],
          ),
        ],
      );

      blocTest<CreatePostBloc, CreatePostState>(
        'emite CreatePostValidationError quando descrição vazia',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostSubmitted(title: 'Título', body: '')),
        expect: () => [
          const CreatePostValidationError(
            errors: ['Descrição é obrigatória'],
          ),
        ],
      );

      blocTest<CreatePostBloc, CreatePostState>(
        'emite CreatePostValidationError quando título excede 200 caracteres',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(CreatePostSubmitted(
          title: 'a' * 201,
          body: 'Corpo',
        )),
        expect: () => [
          const CreatePostValidationError(
            errors: ['Título deve ter no máximo 200 caracteres'],
          ),
        ],
      );

      blocTest<CreatePostBloc, CreatePostState>(
        'emite CreatePostValidationError quando descrição excede 1000 caracteres',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(CreatePostSubmitted(
          title: 'Título',
          body: 'a' * 1001,
        )),
        expect: () => [
          const CreatePostValidationError(
            errors: ['Descrição deve ter no máximo 1000 caracteres'],
          ),
        ],
      );

      blocTest<CreatePostBloc, CreatePostState>(
        'emite múltiplos erros quando título e descrição vazios',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostSubmitted(title: '', body: '')),
        expect: () => [
          const CreatePostValidationError(
            errors: ['Título é obrigatório', 'Descrição é obrigatória'],
          ),
        ],
      );
    });

    group('envio com sucesso', () {
      const createdPost = PostEntity(id: 101, title: 'Título', body: 'Corpo');

      setUp(() {
        mockRepository.createPostResult = (createdPost, null);
      });

      blocTest<CreatePostBloc, CreatePostState>(
        'emite Submitting e depois Success quando dados válidos',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostSubmitted(
          title: 'Título',
          body: 'Corpo',
        )),
        expect: () => [
          const CreatePostSubmitting(),
          const CreatePostSuccess(post: createdPost),
        ],
      );
    });

    group('falha na API', () {
      setUp(() {
        mockRepository.createPostResult = (
          null,
          const ServerFailure(message: 'Erro de rede'),
        );
      });

      blocTest<CreatePostBloc, CreatePostState>(
        'emite Submitting e depois Failure',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostSubmitted(
          title: 'Título',
          body: 'Corpo',
        )),
        expect: () => [
          const CreatePostSubmitting(),
          CreatePostFailure(message: 'Erro de rede'),
        ],
      );
    });

    group('reset', () {
      blocTest<CreatePostBloc, CreatePostState>(
        'emite Initial ao receber CreatePostReset',
        build: () => CreatePostBloc(postRepository: mockRepository),
        act: (b) => b.add(const CreatePostReset()),
        expect: () => [const CreatePostInitial()],
      );
    });
  });
}
