part of 'posts_list_bloc.dart';

sealed class PostsListState extends Equatable {
  const PostsListState();

  @override
  List<Object?> get props => [];
}

final class PostsListInitial extends PostsListState {
  const PostsListInitial();
}

final class PostsListLoading extends PostsListState {
  const PostsListLoading();
}

final class PostsListLoaded extends PostsListState {
  const PostsListLoaded({
    required this.posts,
    this.hasMore = true,
    this.isLoadingMore = false,
  });
  final List<PostEntity> posts;
  final bool hasMore;
  final bool isLoadingMore;

  @override
  List<Object?> get props => [posts, hasMore, isLoadingMore];
}

final class PostsListFailure extends PostsListState {
  const PostsListFailure({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}
