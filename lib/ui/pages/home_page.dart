import 'dart:math';

import 'package:flutter/material.dart';

import 'package:qtwitter/data/models/post_model.dart';
import 'package:qtwitter/data/repositories/post_repository.dart';
import 'package:qtwitter/ui/shared/widgets/avatar.dart';

int generateNumber(int range) {
  return Random().nextInt(range);
}

class HomePage extends StatelessWidget {
  const HomePage({
    required this.postRepository,
    super.key,
  });

  final IPostRepository postRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(context: context),
      body: _postList(),
    );
  }

  AppBar _appBar({required BuildContext context}) {
    return AppBar(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Colors.white
          : Theme.of(context).primaryColor,
      elevation: 1,
      leading: const Padding(
        padding: EdgeInsets.all(10),
        child: Avatar(url: 'https://picsum.photos/200'),
      ),
      title: const Text(
        'Página Inicial',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      actions: const <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          child: Icon(
            Icons.info,
            color: Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _postList() {
    return FutureBuilder(
      future: postRepository.fetchPosts(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final posts = snapshot.data!;

          return ListView.builder(
            itemCount: min(posts.length, 10),
            itemBuilder: (context, index) {
              return _postItem(
                context: context,
                post: posts.elementAt(index),
              );
            },
          );
        }

        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }

  Padding _postItem({required BuildContext context, required Post post}) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Card(
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Avatar(url: 'https://picsum.photos/seed/picsum/200'),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  children: <Widget>[
                    _texts(context: context, post: post),
                    _icons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _texts({required BuildContext context, required Post post}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                post.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 5),
            Text(
              '@${post.title.substring(0, 10)}',
              style: const TextStyle(
                color: Colors.grey,
                // fontSize: 12.0,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                '-',
                style: TextStyle(
                  color: Colors.grey,
                  // fontSize: 12.0,
                ),
              ),
            ),
            Text(
              '${generateNumber(59)} minutos',
              style: const TextStyle(
                color: Colors.grey,
                // fontSize: 12.0,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            post.body,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.start,
            maxLines: 4,
            softWrap: true,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _icons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Icon(Icons.chat, size: 16, color: Colors.grey),
            const SizedBox(
              width: 5,
            ),
            Text(
              generateNumber(100).toString(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const Icon(Icons.repeat, size: 16, color: Colors.grey),
            const SizedBox(
              width: 5,
            ),
            Text(
              generateNumber(100).toString(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const Icon(Icons.favorite, size: 16, color: Colors.grey),
            const SizedBox(
              width: 5,
            ),
            Text(
              generateNumber(100).toString(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const Icon(Icons.share, size: 16, color: Colors.grey),
            const SizedBox(
              width: 5,
            ),
            Text(
              generateNumber(100).toString(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
