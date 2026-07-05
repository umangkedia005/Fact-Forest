import 'package:flutter/material.dart';

class Topic {
  final String id;
  final String title;
  final String description;
  final Color color;
  final Color shadowColor;
  final String iconAsset;

  const Topic({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.shadowColor,
    required this.iconAsset,
  });
}
