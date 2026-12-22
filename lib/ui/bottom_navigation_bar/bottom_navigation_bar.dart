import 'package:farmassist/app_theme.dart';
import 'package:farmassist/ui/bottom_navigation_bar/tab_clipper.dart';
import 'package:farmassist/ui/bottom_navigation_bar/tab_icon.dart';
import 'package:farmassist/ui/bottom_navigation_bar/tab_icon_data.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({
    super.key,
    required this.tabIconsList,
    required this.onTap,
  });

  final Function(int index) onTap;
  final List<TabIconData> tabIconsList;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with TickerProviderStateMixin {
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: <Widget>[
        AnimatedBuilder(
          animation: animationController,
          builder: (BuildContext context, Widget? child) {
            return PhysicalShape(
              color: AppTheme.white,
              elevation: 16.0,
              clipper: TabClipper(
                radius: Tween<double>(begin: 0.0, end: 1.0)
                        .animate(CurvedAnimation(
                          parent: animationController,
                          curve: Curves.fastOutSlowIn,
                        ))
                        .value *
                    38.0,
              ),
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 70,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 8, right: 8, top: 4, bottom: 4),
                      child: Row(
                        children: <Widget>[
                          for (int i = 0; i < widget.tabIconsList.length; ++i)
                            _buildTabIcon(i),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Expanded _buildTabIcon(int i) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: TabIcons(
              tabIconData: widget.tabIconsList[i],
              removeAllSelect: () {
                setRemoveAllSelection(widget.tabIconsList[i]);
                widget.onTap(i);
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              widget.tabIconsList[i].label,
              style: AppTheme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  void setRemoveAllSelection(TabIconData tabIconData) {
    if (!mounted) return;
    setState(() {
      for (final TabIconData tab in widget.tabIconsList) {
        tab.isSelected = tabIconData.index == tab.index;
      }
    });
  }
}
