import 'dart:async';

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

enum HomeProfileTab { home, profile }

class HomeProfileNavigationBar extends StatelessWidget {
  const new({required this.selectedTab, super.key});

  final HomeProfileTab selectedTab;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: NaariColors.paper,
        border: Border(top: BorderSide(color: NaariColors.line1)),
      ),
      child: Row(
        children: [
          _NavigationItem(
            label: 'Home',
            icon: Icons.home_outlined,
            selected: selectedTab == HomeProfileTab.home,
            onTap: () => _navigate(HomeProfileTab.home),
          ),
          _NavigationItem(
            label: 'Profile',
            icon: Icons.person_outline,
            selected: selectedTab == HomeProfileTab.profile,
            onTap: () => _navigate(HomeProfileTab.profile),
          ),
        ],
      ),
    );
  }

  void _navigate(HomeProfileTab tab) {
    if (tab == selectedTab) return;
    final route = tab == HomeProfileTab.home
        ? AppRoutes.home
        : AppRoutes.profile;
    unawaited(Get.offNamed<void>(route));
  }
}

class HomeProfileDrawer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: NaariColors.cream,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Image.asset(
                'assets/images/naari-wordmark.png',
                height: 28,
                fit: BoxFit.contain,
              ),
            ),
            const Divider(height: 1),
            _DrawerItem(
              label: 'Home',
              icon: Icons.home_outlined,
              onTap: () => _openRoute(context, AppRoutes.home),
            ),
            _DrawerItem(
              label: 'Profile',
              icon: Icons.person_outline,
              onTap: () => _openRoute(context, AppRoutes.profile),
            ),
            _DrawerItem(
              label: 'My Projects',
              icon: Icons.folder_open_outlined,
              onTap: () => _openRoute(context, AppRoutes.projects),
            ),
          ],
        ),
      ),
    );
  }

  void _openRoute(BuildContext context, String route) {
    Navigator.of(context).pop();
    unawaited(Get.offNamed<void>(route));
  }
}

class _NavigationItem extends StatelessWidget {
  const new({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? NaariColors.crimson : NaariColors.ink3;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 23, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: NaariTypography.uiLabel(size: 12, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const new({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: NaariColors.ink2),
      title: Text(label, style: NaariTypography.body()),
      onTap: onTap,
    );
  }
}
