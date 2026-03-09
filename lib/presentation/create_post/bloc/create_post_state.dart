part of 'create_post_bloc.dart';

sealed class CreatePostState extends Equatable {
  const CreatePostState();

  @override
  List<Object?> get props => [];
}

final class CreatePostInitial extends CreatePostState {
  const CreatePostInitial();
}

final class CreatePostSubmitting extends CreatePostState {
  const CreatePostSubmitting();
}

final class CreatePostSuccess extends CreatePostState {
  const CreatePostSuccess({required this.post});
  final PostEntity post;

  @override
  List<Object?> get props => [post];
}

final class CreatePostValidationError extends CreatePostState {
  const CreatePostValidationError({required this.errors});
  final List<String> errors;

  @override
  List<Object?> get props => [errors];
}

final class CreatePostFailure extends CreatePostState {
  const CreatePostFailure({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}
