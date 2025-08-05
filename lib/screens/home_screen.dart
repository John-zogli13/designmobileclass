import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../widgets/post_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Articles',
    'Videos',
    'UX/UI Kits',
    'Icons',
    'Illustrations',
  ];

  final List<Post> posts = [
    Post(
      id: '1',
      title: 'Modern Dashboard Design',
      author: 'Alex Johnson',
      views: 1250,
      likes: 85,
      comments: 12,
      imageUrl:
          'https://media.istockphoto.com/id/147280026/fr/photo/produits-dhygi%C3%A8ne-personnelle.jpg?s=612x612&w=0&k=20&c=BvR1gR40NhQC2OgPMU95j-gzWqq6jebde7EWIfygImE=',
      category: 'UX/UI Kits',
    ),
    Post(
      id: '2',
      title: 'Creative Mobile App UI',
      author: 'Sarah Wilson',
      views: 980,
      likes: 67,
      comments: 8,
      imageUrl:
          'https://cdn.shopify.com/s/files/1/0249/6376/files/SHOPIFY-62550_-_1.png?v=1724910718',
      category: 'UX/UI Kits',
    ),
    Post(
      id: '3',
      title: 'Branding & Identity',
      author: 'Mike Chen',
      views: 2100,
      likes: 145,
      comments: 23,
      imageUrl:
          'https://images.unsplash.com/photo-1674027392887-751d6396b710?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fGUlMjBjb21tZXJjZSUyMHN0b3JlfGVufDB8fDB8fHww',
      category: 'Articles',
    ),
    Post(
      id: '4',
      title: 'Icon Set Collection',
      author: 'Emma Davis',
      views: 756,
      likes: 42,
      comments: 5,
      imageUrl:
          'https://c92abd90.delivery.rocketcdn.me/main-files/uploads/2018/01/Top6Sales.png',
      category: 'Icons',
    ),
    Post(
      id: '5',
      title: 'Web Design Trends 2024',
      author: 'David Kumar',
      views: 1890,
      likes: 112,
      comments: 18,
      imageUrl:
          'https://st3.depositphotos.com/1177973/13480/i/450/depositphotos_134801964-stock-photo-body-care-cosmetics.jpg',
      category: 'Articles',
    ),
    Post(
      id: '6',
      title: 'Character Illustrations',
      author: 'Lisa Park',
      views: 1340,
      likes: 89,
      comments: 14,
      imageUrl:
          'https://media.istockphoto.com/id/1479007896/photo/woman-in-bathroom.jpg?s=170667a&w=0&k=20&c=47vzSImS3eQLLGBbnJHaQMo3dkwNwgItA62cJoAZpgs=',
      category: 'Illustrations',
    ),
  ];

  List<Post> get filteredPosts {
    if (selectedCategory == 'All') {
      return posts;
    }
    return posts.where((post) => post.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TALKBAT'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Categories Filter
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: Colors.purple.withValues(alpha: 0.2),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.purple : Colors.grey[600],
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),

          // Posts Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: filteredPosts.length,
              itemBuilder: (context, index) {
                final post = filteredPosts[index];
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
          ),
        ],
      ),
    );
  }
}
