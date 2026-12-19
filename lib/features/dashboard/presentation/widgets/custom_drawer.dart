import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:settla/config/theme/colors.dart';
import 'package:settla/config/theme/theme_extension.dart';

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
            margin: EdgeInsets.only(bottom: 0),
            padding: EdgeInsetsGeometry.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                SizedBox(height: 35.h),
                Row(
                  spacing: 15.w,
                  children: [
                    avatarContainer(context),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alex Johnson', style: textTheme.titleLarge),
                        Text('alex.j@example.com', style: textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  spacing: 25.w,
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
          SizedBox(height: 20.h),
          listTileBuilder(context, LucideIcons.home, 'Home', () {}, true),
          listTileBuilder(
            context,
            LucideIcons.user,
            'Profile',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.plus,
            'Post a lodge',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.building2,
            'My Lodges',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.heart,
            'Saved lodge',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.bell,
            'Notifications',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.search,
            'Search logdges',
            () {},
            isSelected,
          ),
          listTileBuilder(
            context,
            LucideIcons.settings,
            'Settings',
            () {},
            isSelected,
          ),
          DrawerHeader(
            child: Column(
                children: [
                  Divider(color: Theme.of(
                          context,
                        ).colorScheme.outline,),
                  GestureDetector(
                    onTap: () {},
                    child: ListTile(
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadiusGeometry.circular(10.r)
                      // ),
                      title: Text(
                        'Log Out',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Theme.of(
                          context,
                        ).colorScheme.error,
                            ),
                      ),
                      leading: Icon(
                        LucideIcons.logOut,
                        color: Theme.of(
                          context,
                        ).colorScheme.error,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text('Settla v1.0.2', style: textTheme.bodyMedium!.copyWith(),),
                  SizedBox(height: 15.h,)
                ],
              ),
          ),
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
        Text(value, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }

  Widget avatarContainer(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(60.r),
          child: Image.asset(
            'assets/images/avatar1.jpg',
            height: 40.h,
            width: 40.w,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 1,
          right: 1,
          child: Container(
            height: 10.r,
            width: 10.r,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget listTileBuilder(
    BuildContext context,
    IconData leading,

    String title,
    VoidCallback onTap,
    bool isSelected, {
    IconData? trailing,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: GestureDetector(
        onTap: onTap,
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10.r),
          ),
          title: Text(title, style: Theme.of(context).textTheme.titleMedium),
          leading: Icon(leading),
          trailing: Icon(trailing),
          selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
          selectedColor: Theme.of(context).colorScheme.primary,
          selected: isSelected,
        ),
      ),
    );
  }
}
