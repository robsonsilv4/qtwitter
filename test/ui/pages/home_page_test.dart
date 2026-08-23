import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_image_network/mocktail_image_network.dart';

import 'package:qtwitter/data/models/post_model.dart';
import 'package:qtwitter/data/repositories/post_repository.dart';
import 'package:qtwitter/ui/pages/home_page.dart';

class _MockPostRepository extends Mock implements IPostRepository {}

void main() {
  const posts = <Post>[
    Post(
      userId: 1,
      id: 1,
      title: 'primeiro post',
      body: 'corpo do primeiro post',
    ),
    Post(
      userId: 1,
      id: 2,
      title: 'segundo post',
      body: 'corpo do segundo post',
    ),
  ];

  late _MockPostRepository postRepository;

  setUp(() {
    postRepository = _MockPostRepository();
  });

  Future<void> pumpHomePage(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(postRepository: postRepository),
      ),
    );
  }

  testWidgets('shows a loading indicator while posts load', (tester) async {
    final completer = Completer<List<Post>>();

    when(() => postRepository.fetchPosts()).thenAnswer((_) => completer.future);

    await mockNetworkImages(() async {
      await pumpHomePage(tester);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      completer.complete(posts);
      await tester.pumpAndSettle();
    });
  });

  testWidgets('renders the posts', (tester) async {
    when(() => postRepository.fetchPosts()).thenAnswer((_) async => posts);

    await mockNetworkImages(() async {
      await pumpHomePage(tester);
      await tester.pumpAndSettle();
    });

    expect(find.text('Página Inicial'), findsOneWidget);
    expect(find.text('primeiro post'), findsOneWidget);
    expect(find.text('corpo do primeiro post'), findsOneWidget);
    expect(find.text('segundo post'), findsOneWidget);
    expect(find.text('corpo do segundo post'), findsOneWidget);
  });

  testWidgets('shows an empty list when the repository fails', (tester) async {
    when(() => postRepository.fetchPosts()).thenAnswer((_) async => <Post>[]);

    await mockNetworkImages(() async {
      await pumpHomePage(tester);
      await tester.pumpAndSettle();
    });

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });
}
