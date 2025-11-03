import 'package:flutter/material.dart';

class TrendingCard extends StatelessWidget {
  final String category;
  final String imagePath;
  final String title;
  final String sourceLogo;
  final String source;
  final String date;

  const TrendingCard({
    super.key,
    required this.category,
    required this.imagePath,
    required this.title,
    required this.sourceLogo,
    required this.source,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: const Color(0xFFF9FCFE),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image with Category Label
            Stack(
              children: [
                // News Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.asset(
                    imagePath,
                    height: 160,
                    width: 285,
                    fit: BoxFit.cover,
                  ),
                ),
                // Category Chip
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    width: 84,
                    height: 27,
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 8,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2ABAFF),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      category,
                      style: const TextStyle(
                        fontFamily: 'SourceSansPro',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.white,
                        height: 1.0,
                        letterSpacing: 0.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Title of the news
            Container(
              height: 75,
              alignment: Alignment.topLeft,
              child: Text(
                title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Roboto',
                  height: 1.3,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Source logo, source name, verified icon, and date
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(sourceLogo, width: 24, height: 24),
                const SizedBox(width: 8),
                Text(
                  source,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF999999),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.verified, color: Color(0xFF2ABAFF), size: 16),
                const Spacer(),
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF999999),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
