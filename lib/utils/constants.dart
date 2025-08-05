import 'package:flutter/material.dart';

// ===== COULEURS =====
class AppColors {
  // Couleurs principales
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5A52E8);
  static const Color secondary = Color(0xFFFF6B9D);
  static const Color accent = Color(0xFF4ECDC4);

  // Couleurs neutres
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color surfaceDark = Color(0xFF2C2C2C);

  // Couleurs de texte
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textLight = Color(0xFFA0AEC0);

  // Couleurs d'état
  static const Color success = Color(0xFF48BB78);
  static const Color error = Color(0xFFE53E3E);
  static const Color warning = Color(0xFFED8936);
  static const Color info = Color(0xFF3182CE);

  // Couleurs des plateformes
  static const Color behance = Color(0xFF1769FF);
  static const Color pinterest = Color(0xFFBD081C);
  static const Color dribbble = Color(0xFFEA4C89);
  static const Color invision = Color(0xFFFF3366);

  // Couleurs de filtres
  static const List<Color> filterColors = [
    Color(0xFFFF6B9D), // Rose
    Color(0xFF4ECDC4), // Turquoise
    Color(0xFFFFE66D), // Jaune
    Color(0xFF6C63FF), // Violet
    Color(0xFF95E1D3), // Vert menthe
    Color(0xFFFFB347), // Orange
    Color(0xFF87CEEB), // Bleu ciel
    Color(0xFFDDA0DD), // Prune
  ];
}

// ===== DIMENSIONS =====
class AppDimensions {
  // Paddings
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Margins
  static const double marginXS = 4.0;
  static const double marginS = 8.0;
  static const double marginM = 16.0;
  static const double marginL = 24.0;
  static const double marginXL = 32.0;

  // Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Tailles des cartes
  static const double cardHeight = 200.0;
  static const double cardWidth = 150.0;
  static const double cardImageHeight = 120.0;

  // Tailles des boutons
  static const double buttonHeight = 48.0;
  static const double buttonRadius = 24.0;
  static const double iconButtonSize = 40.0;

  // Bottom Navigation
  static const double bottomNavHeight = 70.0;
}

// ===== STYLES DE TEXTE =====
class AppTextStyles {
  // Titres
  static const TextStyle h1 = TextStyle(
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Corps de texte
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Styles spéciaux
  static const TextStyle button = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 10.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textLight,
  );

  static const TextStyle chipText = TextStyle(
    fontSize: 12.0,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
}

// ===== DONNÉES MOCK =====
class AppData {
  // Plateformes
  static const List<Map<String, dynamic>> platforms = [
    {'name': 'Behance', 'color': AppColors.behance, 'icon': Icons.art_track},
    {'name': 'Pinterest', 'color': AppColors.pinterest},
    {
      'name': 'Dribbble',
      'color': AppColors.dribbble,
      'icon': Icons.sports_basketball,
    },
    {
      'name': 'InVision',
      'color': AppColors.invision,
      'icon': Icons.remove_red_eye,
    },
  ];

  // Tags de filtres
  static const List<String> filterTags = [
    'Web Design',
    'Art Direction',
    'UI/UX',
    'Mobile App',
    'Branding',
    'Illustration',
    'Photography',
    'Animation',
    'Typography',
    'Logo Design',
    'Packaging',
    'Print Design',
  ];

  // Catégories pour l'écran d'accueil
  static const List<String> homeCategories = [
    'All',
    'Articles',
    'Videos',
    'UX/UI Kits',
    'Templates',
    'Resources',
    'Tutorials',
  ];

  // Images placeholder
  static const List<String> placeholderImages = [
    'assets/images/placeholder1.jpg',
    'assets/images/placeholder2.jpg',
    'assets/images/placeholder3.jpg',
    'assets/images/placeholder4.jpg',
    'assets/images/placeholder5.jpg',
    'assets/images/placeholder6.jpg',
  ];

  // Données d'exemple pour les posts
  static const List<Map<String, dynamic>> samplePosts = [
    {
      'id': '1',
      'title': 'Creative Mobile App Design',
      'description':
          'Modern and clean mobile application design with beautiful animations',
      'imageUrl': 'assets/images/placeholder1.jpg',
      'views': 1234,
      'likes': 89,
      'comments': 23,
      'author': 'John Doe',
      'category': 'UI/UX',
      'platform': 'Behance',
      'tags': ['Mobile', 'UI/UX', 'Creative'],
    },
    {
      'id': '2',
      'title': 'Brand Identity Design',
      'description': 'Complete brand identity package for a tech startup',
      'imageUrl': 'assets/images/placeholder2.jpg',
      'views': 2156,
      'likes': 145,
      'comments': 67,
      'author': 'Jane Smith',
      'category': 'Branding',
      'platform': 'Dribbble',
      'tags': ['Branding', 'Logo', 'Identity'],
    },
    {
      'id': '3',
      'title': 'E-commerce Website',
      'description':
          'Responsive e-commerce website with modern design principles',
      'imageUrl': 'assets/images/placeholder3.jpg',
      'views': 856,
      'likes': 92,
      'comments': 15,
      'author': 'Mike Johnson',
      'category': 'Web Design',
      'platform': 'Pinterest',
      'tags': ['Web Design', 'E-commerce', 'Responsive'],
    },
  ];
}

// ===== ANIMATIONS =====
class AppAnimations {
  // Durées d'animation
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);

  // Courbes d'animation
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve bounceIn = Curves.bounceIn;
  static const Curve elasticOut = Curves.elasticOut;
}

// ===== STRINGS =====
class AppStrings {
  // Navigation
  static const String home = 'Home';
  static const String filters = 'Filters';
  static const String bookmarks = 'Bookmarks';
  static const String popular = 'Popular';
  static const String profile = 'Profile';

  // Actions
  static const String inspireMe = 'Inspire me';
  static const String viewAll = 'View All';
  static const String readMore = 'Read More';
  static const String showLess = 'Show Less';
  static const String share = 'Share';
  static const String bookmark = 'Bookmark';
  static const String like = 'Like';
  static const String comment = 'Comment';

  // Labels
  static const String platforms = 'Platforms';
  static const String tags = 'Tags';
  static const String colors = 'Colors';
  static const String categories = 'Categories';
  static const String recent = 'Recent';
  static const String trending = 'Trending';
  static const String featured = 'Featured';

  // Messages
  static const String noResults = 'No results found';
  static const String loading = 'Loading...';
  static const String error = 'Something went wrong';
  static const String retry = 'Retry';
  static const String comingSoon = 'Coming Soon';

  // Statistiques
  static const String views = 'views';
  static const String likes = 'likes';
  static const String comments = 'comments';
  static const String followers = 'followers';
  static const String following = 'following';

  // Filtres
  static const String applyFilters = 'Apply Filters';
  static const String clearFilters = 'Clear Filters';
  static const String selectAll = 'Select All';
  static const String deselectAll = 'Deselect All';
}

// ===== ICÔNES =====
class AppIcons {
  // Navigation
  static const IconData home = Icons.home_outlined;
  static const IconData homeSelected = Icons.home;
  static const IconData filter = Icons.tune_outlined;
  static const IconData filterSelected = Icons.tune;
  static const IconData bookmark = Icons.bookmark_outline;
  static const IconData bookmarkSelected = Icons.bookmark;
  static const IconData popular = Icons.trending_up_outlined;
  static const IconData popularSelected = Icons.trending_up;
  static const IconData profile = Icons.person_outline;
  static const IconData profileSelected = Icons.person;

  // Actions
  static const IconData like = Icons.favorite_outline;
  static const IconData likeSelected = Icons.favorite;
  static const IconData comment = Icons.chat_bubble_outline;
  static const IconData share = Icons.share_outlined;
  static const IconData views = Icons.visibility_outlined;
  static const IconData search = Icons.search;
  static const IconData close = Icons.close;
  static const IconData back = Icons.arrow_back_ios;
  static const IconData forward = Icons.arrow_forward_ios;

  // Filtres
  static const IconData colorPalette = Icons.palette_outlined;
  static const IconData tag = Icons.local_offer_outlined;
  static const IconData platform = Icons.apps_outlined;
  static const IconData category = Icons.folder_outlined;
}
