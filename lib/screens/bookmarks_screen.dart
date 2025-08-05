import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../widgets/post_card.dart';
import 'detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Post> bookmarkedPosts = [
      Post(
        id: '7',
        title: 'Minimalist Portfolio Design',
        author: 'Anna Johnson',
        views: 890,
        likes: 45,
        comments: 7,
        imageUrl:
            'https://assets-eu-01.kc-usercontent.com/77bbf83a-1306-0152-fea5-3b5eaf937634/ce30243a-b759-4747-ae74-a685a9eb2a35/GettyImages-1317610306.jpg',
        category: 'UX/UI Kits',
      ),
      Post(
        id: '8',
        title: 'Brand Identity System',
        author: 'Tom Wilson',
        views: 1560,
        likes: 98,
        comments: 15,
        imageUrl:
            'https://www.shutterstock.com/image-photo/beautiful-african-girl-buying-local-600nw-1748495561.jpg',
        category: 'Articles',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
        actions: [IconButton(icon: const Icon(Icons.sort), onPressed: () {})],
      ),
      body:
          bookmarkedPosts.isEmpty
              ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bookmark_border, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'No bookmarks yet',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Save posts you love to find them later',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              )
              : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                ),
                itemCount: bookmarkedPosts.length,
                itemBuilder: (context, index) {
                  final post = bookmarkedPosts[index];
                  return PostCard(
                    post: post,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(post: post),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
