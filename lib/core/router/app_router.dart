import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/post_entity.dart';
import '../../presentation/create_post/pages/create_post_page.dart';
import '../../presentation/posts/pages/post_detail_page.dart';
import '../../presentation/posts/pages/posts_list_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/posts',
  routes: [
    GoRoute(
      path: '/posts',
      name: 'posts',
      builder: (context, state) => const PostsListPage(),
      routes: [
        GoRoute(
          path: 'create',
          name: 'createPost',
          builder: (context, state) => const CreatePostPage(),
        ),
        GoRoute(
          path: ':id',
          name: 'postDetail',
          builder: (context, state) {
            final post = state.extra as PostEntity?;
            if (post == null) {
              return const Scaffold(
                body: Center(child: Text('Post não encontrado')),
              );
            }
            return PostDetailPage(post: post);
          },
        ),
      ],
    ),
  ],
);
