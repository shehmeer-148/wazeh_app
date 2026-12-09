import 'package:flutter/material.dart';

class MasterModuleItem {
  const MasterModuleItem({
    required this.title,
    required this.subtitle,
    required this.countBadge,
    required this.icon,
    required this.category,
  });

  final String title;
  final String subtitle;
  final String countBadge;
  final IconData icon;
  final String category;
}
