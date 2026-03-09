import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/post_local_datasource.dart';
import '../../data/datasources/post_local_datasource_impl.dart';
import '../../data/datasources/post_remote_datasource.dart';
import '../../data/datasources/post_remote_datasource_impl.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/repositories/post_repository.dart';
import '../../presentation/create_post/bloc/create_post_bloc.dart';
import '../../presentation/posts/bloc/posts_list_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> setupInjection() async {
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.options.connectTimeout = const Duration(seconds: 10);
    dio.options.receiveTimeout = const Duration(seconds: 10);
    return dio;
  });

  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<PostLocalDataSource>(
    () => PostLocalDataSourceImpl(prefs: sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(
      remoteDataSource: sl<PostRemoteDataSource>(),
      localDataSource: sl<PostLocalDataSource>(),
    ),
  );

  sl.registerFactory<PostsListBloc>(
    () => PostsListBloc(postRepository: sl<PostRepository>()),
  );
  sl.registerFactory<CreatePostBloc>(
    () => CreatePostBloc(postRepository: sl<PostRepository>()),
  );
}
