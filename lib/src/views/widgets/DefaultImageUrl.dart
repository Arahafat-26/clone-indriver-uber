import 'package:flutter/material.dart';

class DefaultImageUrl extends StatelessWidget {

  String? url;
  double width;
  double height;

  DefaultImageUrl({
    this.url,
    this.width = 50,
    this.height = 50
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url!,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, StackTrace) {
        return Image.asset(
           'assets/img/no_image.jpg',
            width: width,
            height: height,
            fit: BoxFit.contain,
        );
      },
     );
  }
}