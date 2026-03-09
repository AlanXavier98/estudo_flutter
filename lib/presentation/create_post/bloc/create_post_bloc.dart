import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/post_entity.dart';
import '../../../domain/repositories/post_repository.dart';

part 'create_post_event.dart';
part 'create_post_state.dart';

class CreatePostBloc extends Bloc<CreatePostEvent, CreatePostState> {
  CreatePostBloc({required PostRepository postRepository})
      : _postRepository = postRepository,
        super(const CreatePostInitial()) {
    on<CreatePostSubmitted>(_onSubmitted);
    on<CreatePostReset>(_onReset);
  }

  final PostRepository _postRepository;

  Future<void> _onSubmitted(
    CreatePostSubmitted event,
    Emitter<CreatePostState> emit,
  ) async {
    final errors = _validate(event.title, event.body);
    if (errors.isNotEmpty) {
      emit(CreatePostValidationError(errors: errors));
      return;
    }
    emit(const CreatePostSubmitting());
    final (post, failure) = await _postRepository.createPost(
      title: event.title.trim(),
      body: event.body.trim(),
    );
    if (failure != null) {
      emit(CreatePostFailure(message: failure.message ?? 'Erro ao enviar'));
      return;
    }
    emit(CreatePostSuccess(post: post!));
  }

  List<String> _validate(String title, String body) {
    const maxTitleLength = 200;
    const maxBodyLength = 1000;
    final errors = <String>[];
    if (title.trim().isEmpty) {
      errors.add('Título é obrigatório');
    } else if (title.length > maxTitleLength) {
      errors.add('Título deve ter no máximo $maxTitleLength caracteres');
    }
    if (body.trim().isEmpty) {
      errors.add('Descrição é obrigatória');
    } else if (body.length > maxBodyLength) {
      errors.add('Descrição deve ter no máximo $maxBodyLength caracteres');
    }
    return errors;
  }

  void _onReset(CreatePostReset event, Emitter<CreatePostState> emit) {
    emit(const CreatePostInitial());
  }
}
