import 'package:flutter/material.dart';

class FabricModel {
  final String id;
  final String name;
  final String nameHi;
  int pricePerMeter;
  final String quality; // e.g., "4.8/5 • Breathable Pure"
  String careInstructions;
  final List<String> suitableSeason;
  bool inStock;
  final int swatchColorValue;
  final String description;

  FabricModel({
    required this.id,
    required this.name,
    required this.nameHi,
    required this.pricePerMeter,
    required this.quality,
    required this.careInstructions,
    required this.suitableSeason,
    this.inStock = true,
    required this.swatchColorValue,
    required this.description,
  });

  Color get swatchColor => Color(swatchColorValue);

  String localizedName(String lang) => lang == 'hi' ? nameHi : name;
}
