import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NewsSectionHeader extends StatelessWidget {
  final String publisherName;

  const NewsSectionHeader({super.key, required this.publisherName});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section: Header Title
          Text(
            "News by $publisherName",
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Section: Sort and View Options
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left side: Sort by text
              const Text(
                "Sort by:",
                style: TextStyle(
                  color: Color(0xFF999999),
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                "Newest",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.black),

              const Spacer(), // Pushes view icons to the right
              // Right side: View option icons
              SvgPicture.asset(
                'assets/icons/square.svg',
                width: 26,
                height: 26,
                colorFilter: ColorFilter.mode(
                  Colors.blue.shade400,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                'assets/icons/row-vertical.svg',
                width: 26,
                height: 26,
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Section: Search Bar
          TextField(
            decoration: InputDecoration(
              hintText: 'Search "News"',
              hintStyle: const TextStyle(
                fontSize: 18,
                color: Color(0xFF666666),
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: const Icon(Icons.search, color: Colors.black),
              filled: true,
              fillColor: const Color(
                0x4DD9EFF9,
              ), // Light blue background with 30% opacity
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
