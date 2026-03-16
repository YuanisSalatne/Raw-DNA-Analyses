import 'package:flutter/material.dart';

class HealthCategory {
  final String name;
  final String icon;
  final Color color;
  final int totalMarkers;
  final int elevatedCount;
  final int moderateCount;

  const HealthCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.totalMarkers,
    required this.elevatedCount,
    required this.moderateCount,
  });
}
