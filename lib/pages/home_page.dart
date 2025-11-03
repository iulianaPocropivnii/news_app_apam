import 'package:flutter/material.dart';
import '../widgets/home_page/trending_card.dart';
import '../widgets/app_bar/home_app_bar.dart';
import '../widgets/shared/news_post_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const String currentUserName = "Tyler";
    return Scaffold(
      appBar: const HomeAppBar(),
      body: BodyContent(userName: currentUserName),
    );
  }
}

class BodyContent extends StatelessWidget {
  final String userName;
  const BodyContent({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(0),
      children: [
        // Welcome Message
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                "Welcome back, $userName!",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Discover a world of news that matters to you",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontFamily: 'SourceSansPro',
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Trending News
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Trending news",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                  color: Colors.black,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "See all",
                  style: TextStyle(color: Color(0xFF999999), fontSize: 16),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 320,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            clipBehavior: Clip.none,
            children: const [
              TrendingCard(
                category: "Environment",
                imagePath: "assets/images/cover_img_1.png",
                title:
                    "Global Summit on Climate Change: Historic Agreement Reached",
                sourceLogo: "assets/images/bbc_logo.png",
                source: "BBC News",
                date: "Jun 9, 2023",
              ),
              SizedBox(width: 16),
              TrendingCard(
                category: "Technology",
                imagePath: "assets/images/cover_img_2.png",
                title: "Tech Giant’s New AI-powered Chip Released",
                sourceLogo: "assets/images/nyt_logo.png",
                source: "The NY Times",
                date: "Jun 9, 2023",
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Recommendation
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "Recommendation",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: NewsPostCard(
            publisherName: "Forbes",
            publisherLogo: "assets/images/forbes_logo.png",
            date: "Jun 11, 2023",
            title: "Tech Startup Secures \$50 Million Funding for Expansion",
            category: "Business",
            imagePath: "assets/images/cover_img_3.png",
            actionType: NewsCardAction.follow,
            onTapPublisher: () {
              Navigator.pushNamed(context, '/publisher');
            },
          ),
        ),
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: NewsPostCard(
            publisherName: "ESPN",
            publisherLogo: "assets/images/espn_logo.png",
            date: "Jun 11, 2023",
            title: "Star Athlete Breaks World Record in Olympic Event",
            category: "Sports",
            imagePath: "assets/images/cover_img_4.png",
            actionType: NewsCardAction.follow,
            onTapPublisher: () {
              Navigator.pushNamed(context, '/publisher2');
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
