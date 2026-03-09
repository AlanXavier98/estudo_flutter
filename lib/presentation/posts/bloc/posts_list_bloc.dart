import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/api_constants.dart';
import '../../../domain/entities/post_entity.dart';
import '../../../domain/repositories/post_repository.dart';

part 'posts_list_event.dart';
part 'posts_list_state.dart';

class PostsListBloc extends Bloc<PostsListEvent, PostsListState> {
  PostsListBloc({required PostRepository postRepository})
      : _postRepository = postRepository,
        super(const PostsListInitial()) {
    on<PostsListLoadRequested>(_onLoadRequested);
    on<PostsListLoadMoreRequested>(_onLoadMoreRequested);
    on<PostsListPostAdded>(_onPostAdded);
  }

  final PostRepository _postRepository;
  int _currentPage = 0;

  Future<void> _onLoadRequested(
    PostsListLoadRequested event,
    Emitter<PostsListState> emit,
  ) async {
    emit(const PostsListLoading());
    _currentPage = 1;
    final (posts, failure) = await _postRepository.getPostsPage(1);
    if (failure != null) {
      emit(PostsListFailure(message: failure.message ?? 'Erro ao carregar'));
      return;
    }
    final list = posts ?? [];
    final hasMore = list.length >= ApiConstants.postsPageSize;
    _postRepository.cachePosts(list);
    emit(PostsListLoaded(posts: list, hasMore: hasMore));
  }

  Future<void> _onLoadMoreRequested(
    PostsListLoadMoreRequested event,
    Emitter<PostsListState> emit,
  ) async {
    final current = state;
    if (current is! PostsListLoaded ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    emit(PostsListLoaded(
      posts: current.posts,
      hasMore: current.hasMore,
      isLoadingMore: true,
    ));
    final nextPage = _currentPage + 1;
    final (newPosts, failure) = await _postRepository.getPostsPage(nextPage);
    final now = state;
    if (failure != null) {
      if (now is PostsListLoaded) {
        emit(PostsListLoaded(
          posts: now.posts,
          hasMore: now.hasMore,
          isLoadingMore: false,
        ));
      }
      return;
    }
    final appended = newPosts ?? [];
    _currentPage = nextPage;
    final fullList = [...(now is PostsListLoaded ? now.posts : <PostEntity>[]), ...appended];
    final hasMore = appended.length >= ApiConstants.postsPageSize;
    _postRepository.cachePosts(fullList);
    emit(PostsListLoaded(posts: fullList, hasMore: hasMore, isLoadingMore: false));
  }

  void _onPostAdded(PostsListPostAdded event, Emitter<PostsListState> emit) {
    final current = state;
    if (current is PostsListLoaded) {
      final newList = [event.post, ...current.posts];
      emit(PostsListLoaded(
        posts: newList,
        hasMore: current.hasMore,
        isLoadingMore: false,
      ));
      _postRepository.cachePosts(newList);
    }
  }
}
