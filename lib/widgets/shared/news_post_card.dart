import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// Enum for card action type
enum NewsCardAction { follow, more }

class NewsPostCard extends StatelessWidget {
  final String publisherName;
  final String publisherLogo;
  final String date;
  final String title;
  final String category;
  final String imagePath;
  final VoidCallback? onTapPublisher;
  final NewsCardAction actionType;

  const NewsPostCard({
    super.key,
    required this.publisherName,
    required this.publisherLogo,
    required this.date,
    required this.title,
    required this.category,
    required this.imagePath,
    this.onTapPublisher,
    this.actionType = NewsCardAction.more,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FCFE),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header (publisher logo, name, date, action button)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: onTapPublisher,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(publisherLogo, width: 40, height: 40),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        publisherName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.verified,
                        color: Color(0xFF2ABAFF),
                        size: 16,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              _buildActionWidget(),
            ],
          ),

          const SizedBox(height: 16),

          // Section: Title
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          // Category Chip
          Chip(
            label: Text(
              category,
              style: const TextStyle(
                fontFamily: 'SourceSansPro',
                fontWeight: FontWeight.bold,
                fontSize: 14,
                height: 1.0,
                letterSpacing: 0,
                color: Color(0xFF2ABAFF),
              ),
            ),
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: const BorderSide(color: Color(0x4D2ABAFF)),
            ),
          ),

          const SizedBox(height: 12),

          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }

  // Action Widget (Follow button + More icon or only More icon)
  Widget _buildActionWidget() {
    final moreButton = IconButton(
      icon: SvgPicture.asset(
        'assets/icons/more.svg',
        width: 24.0,
        height: 24.0,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
      onPressed: () {},
    );

    if (actionType == NewsCardAction.follow) {
      return Row(
        children: [
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              minimumSize: const Size(91, 37),
              backgroundColor: const Color(0x14121314),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            child: const Text(
              "Follow",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 4),
          moreButton,
        ],
      );
    } else {
      return moreButton;
    }
  }
}
