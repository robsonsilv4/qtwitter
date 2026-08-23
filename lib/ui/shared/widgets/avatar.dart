import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  const Avatar({required this.url, super.key, this.size = 20.0});
  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size,
      backgroundImage: NetworkImage(url),
    );
  }
}
