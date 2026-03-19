import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/image_item.dart';



class DetailScreen extends StatelessWidget {
  final ImageItem image;

  const DetailScreen({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    
    final displayUrl = 'https://picsum.photos/id/${image.id}/800/600';

    return Scaffold(
      appBar: AppBar(
        title: Text(image.author),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: displayUrl,
              placeholder: (_, __) => Container(
                height: 300,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 300,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 50),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Author: ${image.author}',
                    style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 8),
                  Text('Dimensions: ${image.width} x ${image.height}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('ID: ${image.id}', style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}