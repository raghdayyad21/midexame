import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
class CachedImage extends StatelessWidget {
   final String imageUrl;
   final double? imageWidth;
   final double? imageHeight;
  const CachedImage({super.key,
  
   this.imageWidth,  this.imageHeight
  , required this.imageUrl});

  @override
  Widget build(BuildContext context) {
   final Size size = MediaQuery.of(context).size;

    return  CachedNetworkImage(
      width: imageWidth ?? size.width * 0.3,
      height: imageHeight ?? size.height * 0.2,
      fit: BoxFit.cover ,
      imageUrl: imageUrl,
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}