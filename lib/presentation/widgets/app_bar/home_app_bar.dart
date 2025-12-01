import 'package:flutter/material.dart';
import 'custom_app_bar_button.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leadingWidth: 52 + 16,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: CustomAppBarButton(icon: Icons.menu, onPressed: () {}),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: CustomAppBarButton(
            icon: Icons.notifications_none_outlined,
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 16);
}
