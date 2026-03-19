class ImageItem {
  final String id;
  final String author;
  final int width;
  final int height;
  final String url;
  final String downloadUrl;


  ImageItem({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
    required this.url,
    required this.downloadUrl,
  });

  factory ImageItem.fromJson(Map<String, dynamic> json) {
    return ImageItem(
      id: json['id'].toString(), 
      author: json['author'] ?? 'unknown', 
      width: json['width'] ?? 0, 
      height: json['height'] ?? 0, 
      url: json['url'] ?? '', 
      downloadUrl: json['downloadUrl'] ?? '',
      );
  }
}