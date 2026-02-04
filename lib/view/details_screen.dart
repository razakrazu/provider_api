import 'package:flutter/material.dart';
import 'package:provider_app/model/model.dart';

class PhotoDetail extends StatelessWidget {
  final PhotoModel photo;

  const PhotoDetail({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          photo.author,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.cyan[900],
      ),
      body: Center(child: Image.network(photo.imageUrl)),
    );
  }
}
