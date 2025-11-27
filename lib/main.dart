import 'package:flutter/material.dart';
import 'theatre_data.dart';
void main() => runApp(const StatelessApp());

class StatelessApp extends StatelessWidget {
  const StatelessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '- Playmax App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0d1117),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedTopIcon = 0;
  int selectedBottomTab = 1;

  void toggleLike(int index) {
    setState(() {
      animeList[index].isLiked = !animeList[index].isLiked;
    });
  }

  void updateRating(int index, int stars) {
    setState(() {
      animeList[index].rating = stars.toDouble();
    });
  }

  void openDetail(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AnimeDetailScreen(
          anime: animeList[index],
          onLike: () => toggleLike(index),
          onRate: (stars) => updateRating(index, stars),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0d1117),
                  const Color(0xFF0d1117).withOpacity(0.8),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _buildTopIcon(1, Icons.search),
                    const SizedBox(width: 12),
                    _buildTopIcon(2, Icons.calendar_month),
                    const SizedBox(width: 12),
                    _buildTopIcon(3, Icons.notifications_outlined),
                    const SizedBox(width: 12),
                    _buildTopIcon(4, Icons.qr_code_scanner),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () => setState(() => selectedTopIcon = 5),
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedTopIcon == 25
                                ? Colors.yellow
                                : Colors.white.withValues(alpha: 0.3),
                            width: 2,
                          ),
                          color: const Color(0xFFFFC107),
                        ),
                        child: Icon(
                          Icons.person,
                          color: selectedTopIcon == 5 ? Colors.black : Colors.black,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  // Category chips
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _buildCategoryChip('Бүх кино', true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Section 1
                  _buildSectionHeader('САНАЛ БОЛГОХ КИНОНУУД'),
                  const SizedBox(height: 12),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Үргэлжлүүлэх').toList()),
                  const SizedBox(height: 24),
                  // Section 2
                  _buildSectionHeader('Бүх кинонууд'),
                  const SizedBox(height: 12),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Үргэлжлүүлэх').toList()),
                  const SizedBox(height: 24),
                  // Section 3
                  _buildAnimeRow(animeList.where((a) => a.category == 'Өөр ертөнцөд өрнөдөг').toList()),
                  const SizedBox(height: 24),
                  // Section 4

                  _buildAnimeRow(animeList.where((a) => a.category == 'Онцлох').toList()),

                  _buildAnimeRow(animeList.where((a) => a.category == 'Монгол').toList()),
                  // Section 10
                  _buildAnimeRow(animeList.where((a) => a.category == 'Хуучны дурсамж сэргээм').toList()),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Спорт').toList()),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Хөгжим').toList()),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Инээдэм, хөгжилтэй').toList()),
                  _buildAnimeRow(animeList.where((a) => a.category == 'Их үзэлттэй').toList()),
                  const SizedBox(height: 90),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            height: 75,
            decoration: BoxDecoration(
              color: const Color(0xFF0d1117),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomNavItem(0, Icons.home_outlined, 'НҮҮР'),
                _buildBottomNavItem(1, Icons.play_circle_outline, 'АНИМЕ'),
                _buildBottomNavItem(2, Icons.casino_outlined, 'RANDOM'),
                _buildBottomNavItem(3, Icons.movie_outlined, 'КИНО'),
                _buildBottomNavItem(4, Icons.theater_comedy_outlined, 'ТЕАТР'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimeRow(List<AnimeItem> items) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          int realIndex = animeList.indexOf(items[index]);
          return _buildAnimeCard(items[index], realIndex);
        },
      ),
    );
  }

  Widget _buildTopIcon(int index, IconData icon) {
    return GestureDetector(
      onTap: () => setState(() => selectedTopIcon = index),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selectedTopIcon == index ? Colors.white.withOpacity(0.2) : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: selectedTopIcon == index ? Colors.white : Colors.grey[600],
          size: 24,
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(int index, IconData icon, String label) {
    bool isSelected = selectedBottomTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedBottomTab = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.red : Colors.grey[600],
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Colors.red : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.red : const Color(0xFF1a2744),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.red : Colors.white.withOpacity(0.2),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[400],
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: () {},
            child: Row(
              children: [
                Text(
                  'Цааш',
                  style: TextStyle(
                    color: Colors.orange[700],
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: Colors.orange[700],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimeCard(AnimeItem anime, int index) {
    bool showEpisodeNumber = anime.category == 'Үргэлжлүүлэх' ||
        anime.category == 'Шинэ гаргалтууд';
    return GestureDetector(
      onTap: () => openDetail(index),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: anime.imagePath.isNotEmpty
                          ? Image.asset(
                        anime.imagePath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  anime.color.withOpacity(0.6),
                                  anime.color.withOpacity(0.3),
                                ],
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 40,
                                color: Colors.white54,
                              ),
                            ),
                          );
                        },
                      )
                          : Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              anime.color.withOpacity(0.6),
                              anime.color.withOpacity(0.3),
                            ],
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.play_circle_outline,
                            size: 40,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child:  Text(
                          anime.price != null ? anime.price.toString() : "7000₮",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              anime.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
            if (showEpisodeNumber)
              const SizedBox(height: 4),
            if (showEpisodeNumber)
              Text(
                '${anime.episodes}-р анги',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 11,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class AnimeItem {
  String title;
  String? price;
  double rating;
  String year;
  int episodes;
  String category;
  String description;
  bool isLiked;
  String imagePath;
  Color color;

  AnimeItem({
    required this.title,
    this.price,
    required this.rating,
    required this.year,
    required this.episodes,
    required this.category,
    required this.description,
    required this.isLiked,
    required this.imagePath,
    required this.color,
  });
}

class AnimeDetailScreen extends StatelessWidget {
  final AnimeItem anime;
  final VoidCallback onLike;
  final Function(int) onRate;

  const AnimeDetailScreen({
    super.key,
    required this.anime,
    required this.onLike,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 90,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0A1628),
                  Color(0xFF1a2744),
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 300,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                    ),
                    child: anime.imagePath.isEmpty
                        ? Center(
                      child: Icon(
                        Icons.play_circle_filled,
                        size: 80,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    )
                        : Stack(
                      children: [
                        Image.asset(
                          anime.imagePath,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    anime.color.withOpacity(0.6),
                                    anime.color.withOpacity(0.3),
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.broken_image,
                                  size: 80,
                                  color: Colors.grey[600],
                                ),
                              ),
                            );
                          },
                        ),
                        Center(
                          child: Icon(
                            Icons.play_circle_filled,
                            size: 80,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          anime.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.green.withOpacity(0.5),
                                ),
                              ),
                              child: Text(
                                anime.category,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.greenAccent,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '${anime.year} • ${anime.episodes} анги',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            InteractiveStarRating(
                              rating: anime.rating.toInt(),
                              starSize: 28,
                              onRatingChanged: onRate,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${anime.rating}/5',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: onLike,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: anime.isLiked ? Colors.red.withOpacity(0.2) : Colors.grey[800],
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: anime.isLiked ? Colors.red : Colors.grey[700]!,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    CustomPaint(
                                      painter: HeartPainter(
                                        color: anime.isLiked ? Colors.red : Colors.grey[500]!,
                                        isFilled: anime.isLiked,
                                      ),
                                      size: const Size(20, 20),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      anime.isLiked ? 'LIKED' : 'LIKE',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: anime.isLiked ? Colors.red : Colors.grey[400],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Тайлбар',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          anime.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.play_arrow, color: Colors.white, size: 28),
                                SizedBox(width: 8),
                                Text(
                                  'ҮЗЭХ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InteractiveStarRating extends StatefulWidget {
  final int rating;
  final double starSize;
  final Function(int) onRatingChanged;

  const InteractiveStarRating({
    super.key,
    required this.rating,
    required this.starSize,
    required this.onRatingChanged,
  });

  @override
  State<InteractiveStarRating> createState() => _InteractiveStarRatingState();
}

class _InteractiveStarRatingState extends State<InteractiveStarRating> {
  late int currentRating;

  @override
  void initState() {
    super.initState();
    currentRating = widget.rating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              currentRating = index + 1;
            });
            widget.onRatingChanged(index + 1);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: CustomPaint(
              painter: StarPainter(
                color: index < currentRating ? Colors.amber : Colors.grey[700]!,
              ),
              size: Size(widget.starSize, widget.starSize),
            ),
          ),
        );
      }),
    );
  }
}

class StarPainter extends CustomPainter {
  final Color color;

  StarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width * 0.618, size.height * 0.382)
      ..lineTo(size.width, size.height * 0.382)
      ..lineTo(size.width * 0.691, size.height * 0.618)
      ..lineTo(size.width * 0.809, size.height)
      ..lineTo(size.width * 0.5, size.height * 0.764)
      ..lineTo(size.width * 0.191, size.height)
      ..lineTo(size.width * 0.309, size.height * 0.618)
      ..lineTo(0, size.height * 0.382)
      ..lineTo(size.width * 0.382, size.height * 0.382)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class HeartPainter extends CustomPainter {
  final Color color;
  final bool isFilled;

  const HeartPainter({
    required this.color,
    this.isFilled = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = isFilled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();

    path.moveTo(size.width * 0.5, size.height * 0.25);
    path.cubicTo(
      size.width * 0.5, size.height * 0.15,
      size.width * 0.3, 0,
      size.width * 0.15, size.height * 0.15,
    );
    path.cubicTo(
      0, size.height * 0.3,
      0, size.height * 0.5,
      size.width * 0.5, size.height,
    );

    path.moveTo(size.width * 0.5, size.height * 0.25);
    path.cubicTo(
      size.width * 0.5, size.height * 0.15,
      size.width * 0.7, 0,
      size.width * 0.85, size.height * 0.15,
    );
    path.cubicTo(
      size.width, size.height * 0.3,
      size.width, size.height * 0.5,
      size.width * 0.5, size.height,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
