import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/injection/injection.dart';
import 'core/router/app_router.dart';
import 'presentation/create_post/bloc/create_post_bloc.dart';
import 'presentation/posts/bloc/posts_list_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Posts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}

class AppWithBlocs extends StatelessWidget {
  const AppWithBlocs({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<PostsListBloc>()..add(const PostsListLoadRequested())),
        BlocProvider(create: (_) => sl<CreatePostBloc>()),
      ],
      child: const App(),
    );
  }
}
