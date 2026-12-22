import 'package:flutter/material.dart';

class TabIconData {
  TabIconData({
    required this.imagePath,
    required this.index,
    required this.selectedImagePath,
    required this.isSelected,
    this.animationController,
    required this.label,
  });

  String imagePath;
  String selectedImagePath;
  bool isSelected;
  int index;
  String label;
  AnimationController? animationController;

  static List<TabIconData> tabIconsList = <TabIconData>[
    TabIconData(
      imagePath: 'assets/images/farm_management_tab.png',
      selectedImagePath: 'assets/images/farm_management_tab_selected.png',
      index: 0,
      isSelected: true,
      label: 'Manage',
    ),
    TabIconData(
      imagePath: 'assets/images/disease_detection_tab.png',
      selectedImagePath: 'assets/images/disease_detection_tab_selected.png',
      index: 1,
      isSelected: false,
      label: 'Detect',
    ),
    TabIconData(
      imagePath: 'assets/images/user_profile_tab.png',
      selectedImagePath: 'assets/images/user_profile_tab_selected.png',
      index: 2,
      isSelected: false,
      label: 'Me',
    ),
  ];
}
