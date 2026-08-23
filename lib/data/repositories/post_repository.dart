import 'package:dio/dio.dart';

import 'package:qtwitter/data/models/post_model.dart';

abstract class IPostRepository {
  Future<List<Post>> fetchPosts();
}

class PostRepository extends IPostRepository {
  PostRepository({
    required this.url,
    required this.client,
  });

  final String url;
  final Dio client;

  @override
  Future<List<Post>> fetchPosts() async {
    final posts = <Post>[];

    try {
      final response = await client.get<List<dynamic>>(url);

      posts.addAll(
        response.data!.map(
          (post) => Post.fromJson(post as Map<String, dynamic>),
        ),
      );

      return posts;
    } on Exception catch (_) {
      return posts;
    }
  }
}
