import 'package:flutter_test/flutter_test.dart';

import 'package:qtwitter/data/models/post_model.dart';

void main() {
  group('Post', () {
    group('fromJson', () {
      test('creates a post from a json map', () {
        final post = Post.fromJson(<String, dynamic>{
          'userId': 1,
          'id': 1,
          'title': 'sunt aut facere',
          'body': 'quia et suscipit',
        });

        expect(post.userId, 1);
        expect(post.id, 1);
        expect(post.title, 'sunt aut facere');
        expect(post.body, 'quia et suscipit');
      });
    });

    group('toJson', () {
      test('returns a json map', () {
        const post = Post(
          userId: 1,
          id: 1,
          title: 'sunt aut facere',
          body: 'quia et suscipit',
        );

        expect(post.toJson(), <String, dynamic>{
          'userId': 1,
          'id': 1,
          'title': 'sunt aut facere',
          'body': 'quia et suscipit',
        });
      });
    });
  });
}
