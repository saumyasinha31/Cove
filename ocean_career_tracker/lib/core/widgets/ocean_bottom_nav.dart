import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/ocean_colors.dart';
import '../routes/app_routes.dart';

class OceanBottomNav extends StatelessWidget {
  final String currentRoute;

  const OceanBottomNav({
    super.key,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            OceanColors.navy.withOpacity(0.95),
            OceanColors.deepBlue,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: OceanColors.navy.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 65,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.dashboard_rounded,
                label: 'Home',
                route: Routes.dashboard,
                isActive: currentRoute == Routes.dashboard,
              ),
              _buildNavItem(
                icon: Icons.calendar_today_rounded,
                label: 'Calendar',
                route: Routes.calendar,
                isActive: currentRoute == Routes.calendar,
              ),
              _buildNavItem(
                icon: Icons.work_rounded,
                label: 'Jobs',
                route: Routes.jobApplications,
                isActive: currentRoute == Routes.jobApplications,
              ),
              _buildNavItem(
                icon: Icons.folder_rounded,
                label: 'Projects',
                route: Routes.projects,
                isActive: currentRoute == Routes.projects,
              ),
              _buildNavItem(
                icon: Icons.more_horiz_rounded,
                label: 'More',
                route: '',
                isActive: false,
                onTap: _showMoreOptions,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap ?? () => _navigateToRoute(route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: isActive ? OceanColors.aqua.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  icon,
                  color: isActive ? OceanColors.aqua : Colors.white.withOpacity(0.7),
                  size: isActive ? 24 : 22,
                ),
              ),
              const SizedBox(height: 2),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isActive ? OceanColors.aqua : Colors.white.withOpacity(0.7),
                    fontSize: 10,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToRoute(String route) {
    if (route.isNotEmpty && Get.currentRoute != route) {
      Get.offAllNamed(route);
    }
  }

  void _showMoreOptions() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _buildMoreOption(
                icon: Icons.code_rounded,
                title: 'DSA Practice',
                subtitle: 'Track coding problems',
                route: Routes.dsa,
              ),
              _buildMoreOption(
                icon: Icons.quiz_rounded,
                title: 'Interview Questions',
                subtitle: 'Practice interview prep',
                route: Routes.interviewQuestions,
              ),
              _buildMoreOption(
                icon: Icons.school_rounded,
                title: 'Learning',
                subtitle: 'Track your studies',
                route: Routes.learning,
              ),
              _buildMoreOption(
                icon: Icons.build_rounded,
                title: 'Development',
                subtitle: 'Track development work',
                route: Routes.development,
              ),
              _buildMoreOption(
                icon: Icons.storage_rounded,
                title: 'Resources Vault',
                subtitle: 'Store important links',
                route: Routes.resourcesVault,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildMoreOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: OceanColors.teal.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: OceanColors.teal,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: OceanColors.navy,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: OceanColors.oceanBlue.withOpacity(0.8),
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: OceanColors.oceanBlue,
      ),
      onTap: () {
        Get.back();
        Get.toNamed(route);
      },
    );
  }
}