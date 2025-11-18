import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../models/publisher_model.dart';
import '../../models/recommendation_model.dart';
import '../shared/network_image_with_placeholder.dart';

enum NewsCardAction { follow, more }

class NewsPostCard extends StatelessWidget {
  final Recommendation recommendation;
  final VoidCallback? onTapPublisher;
  final NewsCardAction actionType;

  const NewsPostCard({
    super.key,
    required this.recommendation,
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
          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap:
                    onTapPublisher ??
                    () {
                      final publisher = PublisherModel(
                        username: recommendation.publisher,
                        name: recommendation.publisher,
                        verified: recommendation.publisherVerified,
                        logo: recommendation.publisherIcon,
                        bio: "",
                        newsCount: "0",
                        followers: "0",
                        following: 0,
                        isFollowing: false,
                      );
                      Navigator.pushNamed(
                        context,
                        '/publisher',
                        arguments: publisher,
                      );
                    },
                child: NetworkImageWithPlaceholder(
                  imageUrl: recommendation.publisherIcon,
                  width: 40,
                  height: 40,
                  borderRadius: 12,
                  isSvg: recommendation.publisherIcon.endsWith('.svg'),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        recommendation.publisher,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (recommendation.publisherVerified)
                        const Icon(
                          Icons.verified,
                          color: Color(0xFF2ABAFF),
                          size: 16,
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    recommendation.date,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              _buildActionWidget(),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            recommendation.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Chip(
            label: Text(
              recommendation.category,
              style: const TextStyle(
                fontFamily: 'SourceSansPro',
                fontWeight: FontWeight.bold,
                fontSize: 14,
                height: 1.0,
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
          NetworkImageWithPlaceholder(
            imageUrl: recommendation.image,
            width: double.infinity,
            height: 200,
          ),
        ],
      ),
    );
  }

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
