import 'package:flutter/material.dart';
import '../widgets/app_bar/publisher_app_bar.dart';
import '../widgets/publisher_page/publisher_header.dart';
import '../widgets/publisher_page/news_section_header.dart';
import '../widgets/shared/news_post_card.dart';

class PublisherPage extends StatelessWidget {
  const PublisherPage({super.key});

  @override
  Widget build(BuildContext context) {
    const String publisherUsername = "forbesnews";
    const String publisherDisplayName = "Forbes";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const PublisherAppBar(title: publisherUsername),
      body: ListView(
        padding: const EdgeInsets.all(0),
        children: [
          const PublisherHeader(
            name: publisherDisplayName,
            logoUrl: 'assets/images/forbes_logo.png',
            newsCount: "6.8k",
            followersCount: "2.5k",
            followingCount: "100",
            description:
                "Empowering your business journey with expert insights and influential perspectives.",
            isVerified: true,
          ),
          const SizedBox(height: 24),
          const NewsSectionHeader(publisherName: publisherDisplayName),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: NewsPostCard(
              publisherName: "Forbes",
              publisherLogo: "assets/images/forbes_logo.png",
              date: "Jun 11, 2023",
              title: "Tech Startup Secures \$50 Million Funding for Expansion",
              category: "Business",
              imagePath: "assets/images/cover_img_3.png",
              actionType: NewsCardAction.more,
              onTapPublisher: () {
                Navigator.pushNamed(context, '/publisher');
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
