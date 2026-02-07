import 'package:flutter/material.dart';
import 'package:healthy_app/core/extension/context_extension.dart';
import 'package:healthy_app/gen/assets.gen.dart';

class CustomButtonNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomButtonNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: _buildItems(context),
    );
  }

  List<BottomNavigationBarItem> _buildItems(BuildContext context) {
    return [
      _buildItem(icon:Assets.icons.homeIcon, label: context.l10n.home),
      _buildItem(icon: Assets.icons.addIcon, label: context.l10n.add),
      _buildItem(icon: Assets.icons.scanIcon, label: context.l10n.scan),
      _buildItem(icon: Assets.icons.awareIcon, label: context.l10n.aware),
      _buildItem(icon: Assets.icons.userIcon, label: context.l10n.profile),
    ];
  }

  BottomNavigationBarItem _buildItem({
    required AssetGenImage  icon,
    required String label,
  }) {
    return BottomNavigationBarItem( icon: ImageIcon(icon.provider(), size: 24), label: label);
  }
}
