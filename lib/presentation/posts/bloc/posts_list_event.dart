part of 'posts_list_bloc.dart';

sealed class PostsListEvent extends Equatable {
  const PostsListEvent();

  @override
  List<Object?> get props => [];
}

final class PostsListLoadRequested extends PostsListEvent {
  const PostsListLoadRequested();
}

final class PostsListLoadMoreRequested extends PostsListEvent {
  const PostsListLoadMoreRequested();
}

final class PostsListPostAdded extends PostsListEvent {
  const PostsListPostAdded(this.post);
  final PostEntity post;
}
