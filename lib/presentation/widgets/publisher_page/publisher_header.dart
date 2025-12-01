import 'package:flutter/material.dart';
// Importă Entitatea, NU Modelul!
import '../../../domain/entities/publisher.dart';
import '../shared/network_image_with_placeholder.dart';

class PublisherHeader extends StatelessWidget {
  // Schimbă aici din PublisherModel în Publisher
  final Publisher publisher;

  const PublisherHeader({super.key, required this.publisher});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Logo + Stats + Follow Button
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              NetworkImageWithPlaceholder(
                imageUrl: publisher.logo,
                width: 105,
                height: 105,
                isSvg: true,
              ),

              const SizedBox(width: 25),

              SizedBox(
                width: 230,
                height: 108,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatColumn(publisher.newsCount, "News"),
                        _buildStatColumn(publisher.followers, "Followers"),
                        _buildStatColumn(
                          publisher.following.toString(),
                          "Following",
                        ),
                      ],
                    ),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: Text(
                          publisher.isFollowing ? "Following" : "Follow",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Name + Verified
          Row(
            children: [
              Text(
                publisher.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 4),
              if (publisher.verified)
                const Icon(Icons.verified, color: Color(0xFF2ABAFF), size: 20),
            ],
          ),

          const SizedBox(height: 8),

          // Bio
          Text(
            publisher.bio,
            style: const TextStyle(
              fontFamily: 'SourceSansPro',
              fontWeight: FontWeight.w400,
              fontSize: 16,
              height: 26 / 16,
              color: Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 0),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'SourceSansPro',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xFF999999),
          ),
        ),
      ],
    );
  }
}
