import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/image_title.dart';
import '../providers/image_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
@override
void initState() {
  super.initState();

  Future.microtask(() {
    context.read<ImageListProvider>().fetchImages();
  });
}

  @override
  Widget build(BuildContext context) {
    return Consumer<ImageListProvider>(
      builder: (context, provider, child) {
        if(provider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator()),
          );
        }
        if(provider.error != null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('gallery'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${provider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.fetchImages(), 
                    child: const Text('retry'),
                  ),
                ],
              ),
            ),
          );
        }
        
        return Scaffold(
          appBar: AppBar(
            title: const Text('gallery'),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          body: RefreshIndicator(
            onRefresh: () => provider.fetchImages(),
            child: provider.images.isEmpty
              ? const Center(child: Text('no images found'))
              : GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.8,
                  ),
                  itemCount: provider.images.length,
                  itemBuilder: (context, index) {
                    return ImageTitle(image: provider.images[index]);
                  } ,
            )
          )
        );
    });
  }
}