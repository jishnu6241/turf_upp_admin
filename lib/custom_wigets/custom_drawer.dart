import 'package:flutter/material.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class CustomDrawer extends StatefulWidget {
  final TabController tabController;
  const CustomDrawer({super.key, required this.tabController});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  void changeIndex(int index) {
    widget.tabController.animateTo(index);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Container(
        decoration: BoxDecoration(
          color: secondaryColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logo/Brand
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.sports_soccer,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(height: 40),

            // Navigation Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerIconButton(
                    icon: Icons.home_rounded,

                    isSelected: widget.tabController.index == 0,
                    onPressed: () => changeIndex(0),
                  ),
                  const SizedBox(height: 8),
                  DrawerIconButton(
                    icon: Icons.access_time_rounded,

                    isSelected: widget.tabController.index == 1,
                    onPressed: () => changeIndex(1),
                  ),
                  const SizedBox(height: 8),
                  DrawerIconButton(
                    icon: Icons.show_chart_rounded,

                    isSelected: widget.tabController.index == 2,
                    onPressed: () => changeIndex(2),
                  ),
                  const SizedBox(height: 8),
                  DrawerIconButton(
                    icon: Icons.attach_money_rounded,

                    isSelected: widget.tabController.index == 3,
                    onPressed: () => changeIndex(3),
                  ),
                  const SizedBox(height: 8),
                  DrawerIconButton(
                    icon: Icons.account_balance_wallet_rounded,
                    isSelected: widget.tabController.index == 4,
                    onPressed: () => changeIndex(4),
                  ),
                  const SizedBox(height: 8),
                  DrawerIconButton(
                    icon: Icons.lock_reset_rounded,

                    isSelected: widget.tabController.index == 5,
                    onPressed: () {
                      // showDialog(
                      //   context: context,
                      //   builder: (context) => const ChangePasswordDialog(),
                      // );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            DrawerIconButton(icon: Icons.logout_rounded, onPressed: () {}),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class DrawerIconButton extends StatefulWidget {
  final IconData icon;

  final VoidCallback onPressed;
  final bool isSelected;

  const DrawerIconButton({
    super.key,
    required this.icon,

    required this.onPressed,
    this.isSelected = false,
  });

  @override
  State<DrawerIconButton> createState() => _DrawerIconButtonState();
}

class _DrawerIconButtonState extends State<DrawerIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? primaryColor
                : _isHovered
                ? primaryColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.isSelected ? null : widget.onPressed,
              borderRadius: BorderRadius.circular(12),
              child: Icon(
                widget.icon,
                color: widget.isSelected
                    ? Colors.white
                    : _isHovered
                    ? primaryColor
                    : Colors.grey[600],
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
