import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:qtwitter/data/repositories/post_repository.dart';
import 'package:qtwitter/ui/pages/home_page.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QTwitter',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      home: HomePage(
        postRepository: PostRepository(
          url: 'https://jsonplaceholder.typicode.com/posts',
          client: Dio(),
        ),
      ),
    );
  }
}
