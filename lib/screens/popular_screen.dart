import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../widgets/post_card.dart';
import 'detail_screen.dart';

class PopularScreen extends StatefulWidget {
  const PopularScreen({super.key});

  @override
  State<PopularScreen> createState() => _PopularScreenState();
}

class _PopularScreenState extends State<PopularScreen> {
  String selectedTimeframe = 'This Week';

  final List<String> timeframes = [
    'Today',
    'This Week',
    'This Month',
    'All Time',
  ];

  final List<Post> popularPosts = [
    Post(
      id: '9',
      title: 'Award-Winning App Design',
      author: 'Creative Studio',
      views: 5420,
      likes: 287,
      comments: 45,
      imageUrl:
          'https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg?cs=srgb&dl=pexels-souvenirpixels-414612.jpg&fm=jpg',
      category: 'UX/UI Kits',
    ),
    Post(
      id: '10',
      title: 'Future of Web Design',
      author: 'Design Guru',
      views: 4890,
      likes: 234,
      comments: 38,
      imageUrl:
          'https://framerusercontent.com/images/pJQkzaxYgpEX9FwuJQmZL1qdVg.jpg',
      category: 'Articles',
    ),
    Post(
      id: '11',
      title: 'Premium Icon Pack',
      author: 'Icon Master',
      views: 3560,
      likes: 198,
      comments: 22,
      imageUrl:
          'https://custom-images.strikinglycdn.com/res/hrscywv4p/image/upload/c_limit,fl_lossy,h_9000,w_1200,f_auto,q_auto/8103728/118062_699085.png',
      category: 'Icons',
    ),
    Post(
      id: '12',
      title: 'Motion Design Trends',
      author: 'Animation Pro',
      views: 3240,
      likes: 167,
      comments: 31,
      imageUrl:
          'https://videowise.com/hubfs/Top%2029%20Product%20Video%20Ideas%20to%20Increase%20Sales.jpg',
      category: 'Videos',
    ),
    Post(
      id: '13',
      title: 'Color Theory Guide',
      author: 'Design Teacher',
      views: 2980,
      likes: 145,
      comments: 19,
      imageUrl:
          'https://plus.unsplash.com/premium_photo-1684785617500-fb22234eeedd?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8b25saW5lJTIwc3RvcmV8ZW58MHx8MHx8fDA%3D',
      category: 'Articles',
    ),
    Post(
      id: '14',
      title: 'Character Illustration Set',
      author: 'Illustrator Pro',
      views: 2750,
      likes: 134,
      comments: 16,
      imageUrl:
          'https://abasto.com/wp-content/uploads/2024/04/consumers-grocery-shopping-consumidores-compra-de-comestibles.webp',
      category: 'Illustrations',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                selectedTimeframe = value;
              });
            },
            itemBuilder: (BuildContext context) {
              return timeframes.map((String timeframe) {
                return PopupMenuItem<String>(
                  value: timeframe,
                  child: Row(
                    children: [
                      Text(timeframe),
                      if (timeframe == selectedTimeframe) ...[
                        const Spacer(),
                        const Icon(Icons.check, color: Colors.purple),
                      ],
                    ],
                  ),
                );
              }).toList();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(selectedTimeframe, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Top trending banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade400, Colors.pink.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.trending_up, color: Colors.white, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Trending Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Discover the most popular designs',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Popular posts grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: popularPosts.length,
              itemBuilder: (context, index) {
                final post = popularPosts[index];
                return Stack(
                  children: [
                    PostCard(
                      post: post,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(post: post),
                          ),
                        );
                      },
                    ),
                    // Ranking badge
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: _getRankingColor(index),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getRankingColor(int index) {
    switch (index) {
      case 0:
        return Colors.amber; // Gold
      case 1:
        return Colors.grey.shade400; // Silver
      case 2:
        return Colors.orange.shade400; // Bronze
      default:
        return Colors.purple;
    }
  }
}
