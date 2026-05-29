import 'package:flutter/material.dart';

class ServiceCategoryModel {
  final String id;
  final String name;
  final String description;
  final String image;
  final IconData icon;

  ServiceCategoryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.icon,
  });
}
