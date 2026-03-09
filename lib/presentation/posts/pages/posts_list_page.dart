import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/post_entity.dart';
import '../bloc/posts_list_bloc.dart';
import '../widgets/post_list_tile.dart';

class PostsListPage extends StatefulWidget {
  const PostsListPage({super.key});

  @override
  State<PostsListPage> createState() => _PostsListPageState();
}

class _PostsListPageState extends State<PostsListPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final state = context.read<PostsListBloc>().state;
    if (state is! PostsListLoaded ||
        !state.hasMore ||
        state.isLoadingMore) {
      return;
    }
    const threshold = 200.0;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - threshold) {
      context.read<PostsListBloc>().add(const PostsListLoadMoreRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await context.push<PostEntity?>('/posts/create');
              if (result != null && context.mounted) {
                context.read<PostsListBloc>().add(PostsListPostAdded(result));
              }
            },
            tooltip: 'Novo post',
          ),
        ],
      ),
      body: BlocConsumer<PostsListBloc, PostsListState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is PostsListLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PostsListFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => context
                        .read<PostsListBloc>()
                        .add(const PostsListLoadRequested()),
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }
          if (state is PostsListLoaded) {
            final posts = state.posts;
            if (posts.isEmpty) {
              return const Center(child: Text('Nenhum post encontrado.'));
            }
            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<PostsListBloc>()
                    .add(const PostsListLoadRequested());
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: posts.length + (state.hasMore && state.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= posts.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final post = posts[index];
                  return PostListTile(
                    post: post,
                    onTap: () => context.push('/posts/${post.id}', extra: post),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
