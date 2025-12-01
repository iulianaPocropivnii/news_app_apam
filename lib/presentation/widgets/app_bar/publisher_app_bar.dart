import 'package:flutter/material.dart';
import 'custom_app_bar_button.dart';

class PublisherAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const PublisherAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: false,
      titleSpacing: 30,
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Roboto',
          fontWeight: FontWeight.w500,
          fontSize: 22,
          height: 1.0,
          letterSpacing: 0.0,
          color: Colors.black,
        ),
      ),
      leadingWidth: 68,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: CustomAppBarButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: CustomAppBarButton(icon: Icons.more_vert, onPressed: () {}),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 16);
}
