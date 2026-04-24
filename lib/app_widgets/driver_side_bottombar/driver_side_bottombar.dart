import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';

import '../../views/bookings_driver/bookings_screen_driver.dart';
import '../../views/constants/app_colors.dart';
import '../../views/constants/app_icons.dart';
import '../../views/driver_side_home/driver_home.dart';
import '../../views/locations/locations_screen.dart';
import '../../views/settings/settings_screen.dart';

class DriverSideBottombar extends StatefulWidget {
  const DriverSideBottombar({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<DriverSideBottombar> createState() => _DriverSideBottombarState();
}

class _DriverSideBottombarState extends State<DriverSideBottombar> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  final _pages = const [
    DriverHome(),
    DelayedDisplay(
      slidingBeginOffset: Offset(0, 0),
      fadeIn: true,
      child: BookingsScreenDriver(),
    ),
    DelayedDisplay(
      slidingBeginOffset: Offset(0, 0),
      fadeIn: true,
      child: LocationsScreen(),
    ),
    SettingsScreen(),
  ];

  static const Color pillBg = Color(0x1A21C7C7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 90,
          padding: const EdgeInsets.symmetric(horizontal: 10),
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
                label: 'Locations',
                icon: NavBarIcons.locationIcon,
                selected: _index == 2,
                primary: AppColors.primaryColor,
                pillBg: pillBg,
                inactive: AppColors.blackColor.withValues(alpha: 0.6),
                onTap: () => setState(() => _index = 2),
              ),
              _NavItem(
                label: 'Settings',
                icon: NavBarIcons.settingsIcon,
                selected: _index == 3,
                primary: AppColors.primaryColor,
                pillBg: pillBg,
                inactive: AppColors.blackColor.withValues(alpha: 0.6),
                onTap: () => setState(() => _index = 3),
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
              horizontal: selected ? 12 : 0,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: selected ? pillBg : Colors.transparent,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  icon,
                  scale: 4.4,
                  color: selected
                      ? AppColors.secondaryColor
                      : AppColors.blackColor.withValues(alpha: 0.6),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: selected ? 'Semi-bold' : 'medium',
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
