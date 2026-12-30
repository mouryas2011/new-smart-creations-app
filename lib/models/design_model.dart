import 'package:flutter/material.dart';

class DesignModel {
  final String id;
  final String code;
  final String title;
  final String titleHi;
  final String category; // Kurti, Blouse, Suit, Gown, Western Dresses, Party Wear, Traditional Wear
  final List<String> season; // Summer, Winter, Rainy, Wedding, Festival, Party Wear
  final List<String> occasion; // Wedding, Engagement, Birthday, Office, Casual, Traditional
  final List<String> images;
  final String? videoUrl;
  final String? model3dUrl;
  int baseStitchingPrice;
  bool isTrending;
  bool active;
  final int accentColorValue;
  final String description;
  final List<String> customizationTags;

  DesignModel({
    required this.id,
    required this.code,
    required this.title,
    required this.titleHi,
    required this.category,
    required this.season,
    required this.occasion,
    required this.images,
    this.videoUrl,
    this.model3dUrl,
    required this.baseStitchingPrice,
    this.isTrending = false,
    this.active = true,
    required this.accentColorValue,
    required this.description,
    this.customizationTags = const ['Custom Fit', 'Lining Optional', 'Zari / Embroidery'],
  });

  Color get accentColor => Color(accentColorValue);

  String localizedTitle(String lang) => lang == 'hi' ? titleHi : title;
}
