// lib/models/revenue_data.dart

// Data model for quarterly revenue bar chart
class RevenueData {
  final String quarter;
  final double revenue;

  RevenueData({
    required this.quarter,
    required this.revenue,
  });
}