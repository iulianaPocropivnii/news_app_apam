import 'package:flutter/material.dart';
import '../widgets/app_bar/publisher_app_bar.dart';
import '../widgets/publisher_page/publisher_header.dart';
import '../widgets/publisher_page/news_section_header.dart';
import '../widgets/shared/news_post_card.dart';

class PublisherPage2 extends StatelessWidget {
  const PublisherPage2({super.key});

  @override
  Widget build(BuildContext context) {
    const String publisherUsername = "espnsnews";
    const String publisherDisplayName = "ESPN";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const PublisherAppBar(title: publisherUsername),
      body: ListView(
        padding: const EdgeInsets.all(0),
        children: [
          const PublisherHeader(
            name: publisherDisplayName,
            logoUrl: 'assets/images/espn_logo.png',
            newsCount: "12k",
            followersCount: "1.4k",
            followingCount: "4",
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
              publisherLogo: "assets/images/espn_logo.png",
              date: "Jun 11, 2023",
              title: "Star Athlete Breaks World Record in Olympic Event",
              category: "Sports",
              imagePath: "assets/images/cover_img_4.png",
              actionType: NewsCardAction.more,
              onTapPublisher: () {
                Navigator.pushNamed(context, '/publisher2');
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
