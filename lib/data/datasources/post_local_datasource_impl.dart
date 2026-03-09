import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/post_model.dart';
import 'post_local_datasource.dart';

const _cacheKey = 'cached_posts';

final class PostLocalDataSourceImpl implements PostLocalDataSource {
  PostLocalDataSourceImpl({required SharedPreferences prefs}) : _prefs = prefs;

  final SharedPreferences _prefs;

  @override
  Future<List<PostModel>> getCachedPosts() async {
    final json = _prefs.getString(_cacheKey);
    if (json == null) return [];
    final list = jsonDecode(json) as List<dynamic>?;
    if (list == null) return [];
    return list
        .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> cachePosts(List<PostModel> posts) async {
    final list = posts.map((e) => e.toJson()).toList();
    await _prefs.setString(_cacheKey, jsonEncode(list));
  }
}
