// lib/models/stock_comparison.dart

// Data model for stock comparison table
class StockComparison {
  final String symbol;
  final double price;
  final double change;
  final double changePercent;

  StockComparison({
    required this.symbol,
    required this.price,
    required this.change,
    required this.changePercent,
  });

  bool get isPositiveChange => change >= 0;
}