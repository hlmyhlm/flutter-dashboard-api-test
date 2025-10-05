// lib/models/portfolio_data.dart

import 'package:flutter/material.dart';

// Data model for portfolio allocation pie chart
class PortfolioData {
  final String name;
  final double value;
  final Color color;

  PortfolioData({
    required this.name,
    required this.value,
    required this.color,
  });
}