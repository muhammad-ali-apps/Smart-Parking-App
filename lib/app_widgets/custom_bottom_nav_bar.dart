import 'package:flutter/material.dart';

import '../views/bookings/bookings_screen.dart';
import '../views/constants/app_colors.dart';
import '../views/constants/app_icons.dart';
import '../views/home/home_screen.dart';
import '../views/settings/settings_screen.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  final _pages = const [HomeScreen(), BookingsScreen(), SettingsScreen()];

  static const Color pillBg = Color(0x1A21C7C7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 18,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                label: 'Home',
                icon: NavBarIcons.homeIcon,
                selected: _index == 0,
                primary: AppColors.primaryColor,
                pillBg: pillBg,
                inactive: AppColors.blackColor.withValues(alpha: 0.6),
                onTap: () => setState(() => _index = 0),
              ),
              _NavItem(
                label: 'Bookings',
                icon: NavBarIcons.bookingsIcon,
                selected: _index == 1,
                primary: AppColors.primaryColor,
                pillBg: pillBg,
                inactive: AppColors.blackColor.withValues(alpha: 0.6),
                onTap: () => setState(() => _index = 1),
              ),
              _NavItem(
                label: 'Settings',
                icon: NavBarIcons.settingsIcon,
                selected: _index == 2,
                primary: AppColors.primaryColor,
                pillBg: pillBg,
                inactive: AppColors.blackColor.withValues(alpha: 0.6),
                onTap: () => setState(() => _index = 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.primary,
    required this.pillBg,
    required this.inactive,
    required this.onTap,
  });
  final String label;
  final String icon;
  final bool selected;
  final Color primary;
  final Color pillBg;
  final Color inactive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: EdgeInsets.symmetric(
              horizontal: selected ? 10 : 10,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: selected ? pillBg : Colors.transparent,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  icon,
                  scale: 4.5,
                  color: selected
                      ? AppColors.secondaryColor
                      : AppColors.blackColor.withValues(alpha: 0.6),
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: selected ? 'semi-bold' : 'medium',
                    fontSize: 12,
                    color: selected
                        ? const Color(0xff0A2A43)
                        : AppColors.blackColor.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
