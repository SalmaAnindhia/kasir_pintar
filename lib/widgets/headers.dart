import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';

/// Header dengan tombol back konsisten untuk layar isi.
class AppHeader extends StatelessWidget {
  final String title;
  final Widget? leading;
  final Widget? trailing;
  final bool showBack;

  const AppHeader({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: DesignTokens.appBarHeight,
      padding: EdgeInsetsDirectional.only(
        start: DesignTokens.spaceMd,
        end: DesignTokens.spaceMd,
        top: DesignTokens.spaceMd,
        bottom: DesignTokens.spaceMd * 0.6,
      ),
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0x80000000),
            blurRadius: 2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            InkWell(
              onTap: () {
                if (showBack) Navigator.of(context).pop();
              },
              borderRadius:
                  BorderRadius.circular(DesignTokens.radiusMd),
              child: Container(
                padding: EdgeInsets.all(DesignTokens.spaceSm),
                child: leading!,
              ),
            ),
            if (leading != null) const SizedBox(width: DesignTokens.spaceSm),
          ],
          Expanded(
            child: Text(
              title,
              style: DesignTokens.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (trailing != null) ...[
            trailing!,
          ],
        ],
      ),
    );
  }
}

/// Bar navigasi bawah (bottom navigation) untuk Home.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItem> items;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: DesignTokens.surface,
        boxShadow: [
          BoxShadow(
            color: DesignTokens.textAssistive.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: DesignTokens.primary,
        unselectedItemColor: DesignTokens.textAssistive,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedLabelStyle:
            DesignTokens.bodySmall.copyWith(fontWeight: FontWeight.w600),
        items: items.map((item) {
          return BottomNavigationBarItem(
            icon: Icon(item.icon),
            activeIcon: Icon(item.icon),
            label: item.label,
            );
            }).toList(),
      ),
    );
  }
}

class BottomNavItem {
  final IconData icon;
  final String label;

  BottomNavItem({required this.icon, required this.label});
}
