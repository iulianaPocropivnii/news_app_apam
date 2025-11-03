import 'package:flutter/material.dart';

class PublisherHeader extends StatelessWidget {
  final String logoUrl;
  final String newsCount;
  final String followersCount;
  final String followingCount;
  final String name;
  final String description;
  final bool isVerified;

  const PublisherHeader({
    super.key,
    required this.logoUrl,
    required this.newsCount,
    required this.followersCount,
    required this.followingCount,
    required this.name,
    required this.description,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Section: Logo + Stats + Follow Button
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  logoUrl,
                  width: 108,
                  height: 108,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 40),

              // Stats and Follow Button Container
              Container(
                width: 256,
                height: 108,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Row: Statistics
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatColumn(newsCount, "News"),
                        _buildStatColumn(followersCount, "Followers"),
                        _buildStatColumn(followingCount, "Following"),
                      ],
                    ),

                    // Follow Button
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
                        child: const Text(
                          "Follow",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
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

          // Section: Publisher Name + Verified Badge
          Row(
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 4),
              if (isVerified)
                const Icon(Icons.verified, color: Color(0xFF2ABAFF), size: 20),
            ],
          ),

          const SizedBox(height: 8),

          // Section: Publisher Description
          Text(
            description,
            style: const TextStyle(
              fontFamily: 'SourceSansPro',
              fontWeight: FontWeight.w400,
              fontSize: 16,
              height: 26 / 16, // line-height 26px
              letterSpacing: 0.0,
              color: Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }

  // Helper: Builds a vertical column for each statistic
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
            fontSize: 20,
            height: 1.0,
            letterSpacing: 0.0,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'SourceSansPro',
            fontWeight: FontWeight.w400,
            fontSize: 16,
            height: 1.0,
            letterSpacing: 0.0,
            color: Color(0xFF999999),
          ),
        ),
      ],
    );
  }
}
