import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:settla/config/colors.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isSelected = false;
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              children: [
                Row(
                  children: [
                    avatarContainer(),
                    Column(
                      children: [
                        Text('Alex Johnson', style: textTheme.titleMedium),
                        Text('alex.j@example.com', style: textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 25.h),
                Row(
                  children: [
                    statsBuilder(context, 'LODGES', '3'),
                    statsBuilder(context, 'SAVED', '12'),
                    statsBuilder(context, 'VIEWS', '1.4k'),
                  ],
                ),
                SizedBox(height: 25.h),
              ],
            ),
          ),
          listTileBuilder(LucideIcons.home, 'Home', () {}, true),
          listTileBuilder(LucideIcons.user, 'Profile', () {}, isSelected),
          listTileBuilder(LucideIcons.plus, 'Post a lodge', () {}, isSelected),
          listTileBuilder(LucideIcons.building2, 'My Lodges', () {}, isSelected),
          listTileBuilder(LucideIcons.heart, 'Saved lodge', () {}, isSelected),
          listTileBuilder(LucideIcons.bell, 'Notifications', () {}, isSelected),
          listTileBuilder(LucideIcons.search, 'Search logdges', () {}, isSelected),
          listTileBuilder(LucideIcons.settings, 'Settings', () {}, isSelected),
          listTileBuilder(LucideIcons.logOut, 'Log Out', () {}, isSelected),
        ],
      ),
    );
  }

  Widget statsBuilder(BuildContext context, String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }

  Widget avatarContainer() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20.r),
          child: Image.asset(
            'assets/images/avatar1.jpg',
            height: 100.h,
            width: 100.w,
          ),
        ),
        Positioned(
          bottom: 1,
          right: 1,
          child: Container(
            height: 10.r,
            width: 10.r,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget listTileBuilder(
    IconData leading,

    String title,
    VoidCallback onTap,
    bool isSelected, {
    IconData? trailing,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        title: Text(title),
        leading: Icon(leading),
        trailing: Icon(trailing),
        selectedColor: AppColors.primaryColor,
        selected: isSelected,
      ),
    );
  }
}
