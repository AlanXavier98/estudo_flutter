part of 'create_post_bloc.dart';

sealed class CreatePostEvent extends Equatable {
  const CreatePostEvent();

  @override
  List<Object?> get props => [];
}

final class CreatePostSubmitted extends CreatePostEvent {
  const CreatePostSubmitted({required this.title, required this.body});
  final String title;
  final String body;
}

final class CreatePostReset extends CreatePostEvent {
  const CreatePostReset();
}
