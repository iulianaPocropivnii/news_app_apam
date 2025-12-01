import 'package:flutter/material.dart';
import '../../../domain/entities/news.dart';
import '../shared/network_image_with_placeholder.dart';

class TrendingCard extends StatelessWidget {
  final News news;

  const TrendingCard({super.key, required this.news});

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
                  child: Image.network(
                    news.image, // URL din JSON
                    height: 160,
                    width: 285,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 160,
                        width: 285,
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.blue,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 160,
                        width: 285,
                        color: Colors.grey[300],
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image, size: 40),
                      );
                    },
                  ),
                ),

                // Category Chip
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    width: 84,
                    height: 27,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2ABAFF),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      news.category,
                      style: const TextStyle(
                        fontFamily: 'SourceSansPro',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.white,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Title
            Container(
              height: 75,
              alignment: Alignment.topLeft,
              child: Text(
                news.title,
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

            // Publisher logo, name, verified, date
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                NetworkImageWithPlaceholder(
                  imageUrl: news.publisherIcon,
                  width: 24,
                  height: 24,
                  isSvg: true,
                ),
                const SizedBox(width: 8),
                Text(
                  news.publisher,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF999999),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 4),
                if (news.isVerified)
                  const Icon(
                    Icons.verified,
                    color: Color(0xFF2ABAFF),
                    size: 16,
                  ),
                const Spacer(),
                Text(
                  news.date,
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
