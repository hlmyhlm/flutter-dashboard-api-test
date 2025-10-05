// lib/services/api_service.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/time_series_data.dart';
import '../models/portfolio_data.dart';
import '../models/revenue_data.dart';
import '../models/stock_comparison.dart';

class ApiService {
  // Using JSONPlaceholder - completely free API with no limits for teaching
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';


  // Fetch posts data to show post analytics over time
  static Future<List<TimeSeriesData>> fetchStockData() async {
    try {
      // Using posts data to show actual post analytics with trending patterns
      final response = await http.get(Uri.parse('$_baseUrl/posts'));

      if (response.statusCode == 200) {
        final List<dynamic> posts = json.decode(response.body);
        
        // Create time series showing cumulative posts with realistic variations
        List<TimeSeriesData> result = [];
        DateTime startDate = DateTime.now().subtract(Duration(days: 30));
        
        // Generate 30 days of data with cumulative posting activity
        int cumulativePosts = 0;
        for (int day = 0; day < 30; day++) {
          // Simulate varying daily post creation (1-8 posts per day)
          int dailyPosts = 1 + (day * 7 + posts.length) % 8;
          cumulativePosts += dailyPosts;
          
          // Add some realistic variation based on day of week
          double weekdayMultiplier = (day % 7 == 0 || day % 7 == 6) ? 0.7 : 1.0; // Weekends slower
          double adjustedValue = cumulativePosts * weekdayMultiplier;
          
          result.add(TimeSeriesData(
            date: startDate.add(Duration(days: day)),
            closePrice: adjustedValue,
          ));
        }
        
        // Ensure we have at least some data
        if (result.isEmpty) {
          return _getFallbackStockData();
        }
        
        return result;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error fetching posts data: $e');
      return _getFallbackStockData();
    }
  }

  // Fetch users data to show distribution by city
  static Future<List<PortfolioData>> fetchForexPortfolio() async {
    try {
      // Using users data to show actual city distribution with enhanced variety
      final response = await http.get(Uri.parse('$_baseUrl/users'));
      
      if (response.statusCode == 200) {
        final List<dynamic> users = json.decode(response.body);
        
        // Group users by city and add simulated population data
        Map<String, double> usersByCity = {};
        for (var user in users) {
          String city = user['address']['city'] as String;
          // Simulate varying city populations (some cities are larger)
          double cityPopulation = (city.length * 1500 + user['id'] * 800) % 12000 + 1000;
          usersByCity[city] = (usersByCity[city] ?? 0) + cityPopulation;
        }
        
        // Sort by population and take top 8 for better visualization
        var sortedCities = usersByCity.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        
        // Convert to portfolio data with varied sizes
        final result = sortedCities.take(8).map((entry) {
          return PortfolioData(
            name: entry.key.length > 12 ? entry.key.substring(0, 12) + '...' : entry.key, // Truncate long names
            value: entry.value / 100, // Scale down for better chart display
            color: _getColorForIndex(entry.key.hashCode),
          );
        }).toList();
        
        // Ensure we have at least some data
        if (result.isEmpty) {
          return _getFallbackPortfolioData();
        }
        
        return result;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error fetching users data: $e');
      return _getFallbackPortfolioData();
    }
  }

  // Fetch albums data to show user engagement levels
  static Future<List<RevenueData>> fetchCryptoQuarterly() async {
    try {
      // Using albums data to show user engagement with varied activity levels
      final response = await http.get(Uri.parse('$_baseUrl/albums'));
      
      if (response.statusCode == 200) {
        final List<dynamic> albums = json.decode(response.body);
        
        // Calculate engagement scores based on album titles and user activity
        Map<int, double> engagementByUser = {};
        for (var album in albums) {
          int userId = album['userId'] as int;
          String title = album['title'] as String;
          
          // Calculate engagement score based on title length and user patterns
          double titleScore = title.length * 2.5;
          double userActivityBonus = (userId % 3 == 0) ? 150 : 0; // Some users more active
          double engagementScore = titleScore + userActivityBonus + (userId * 25);
          
          engagementByUser[userId] = (engagementByUser[userId] ?? 0) + engagementScore;
        }
        
        // Convert to revenue data with varied engagement levels
        final result = engagementByUser.entries.map((entry) {
          return RevenueData(
            quarter: 'User ${entry.key}',
            revenue: entry.value / 10, // Scale down for better visualization
          );
        }).toList();
        
        // Sort by engagement for better visualization
        result.sort((a, b) => b.revenue.compareTo(a.revenue));
        
        // Ensure we have at least some data
        if (result.isEmpty) {
          return _getFallbackRevenueData();
        }
        
        return result;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error fetching albums data: $e');
      return _getFallbackRevenueData();
    }
  }

  // Fetch todos data to show productivity metrics by user
  static Future<List<StockComparison>> fetchStockComparison() async {
    try {
      // Using todos data to show productivity metrics with varied performance
      final response = await http.get(Uri.parse('$_baseUrl/todos'));
      
      if (response.statusCode == 200) {
        final List<dynamic> todos = json.decode(response.body);
        
        // Group todos by userId and calculate enhanced productivity metrics
        Map<int, List<bool>> todosByUser = {};
        Map<int, double> complexityByUser = {};
        
        for (var todo in todos) {
          int userId = todo['userId'] as int;
          bool completed = todo['completed'] as bool;
          String title = todo['title'] as String;
          
          todosByUser[userId] = todosByUser[userId] ?? [];
          todosByUser[userId]!.add(completed);
          
          // Calculate task complexity based on title length (longer = more complex)
          double taskComplexity = title.length / 10.0;
          complexityByUser[userId] = (complexityByUser[userId] ?? 0) + taskComplexity;
        }
        
        // Convert to stock comparison data with productivity scores
        final result = todosByUser.entries.map((entry) {
          final userId = entry.key;
          final userTodos = entry.value;
          final completed = userTodos.where((todo) => todo).length;
          final total = userTodos.length;
          final completionRate = total > 0 ? (completed / total) * 100 : 0.0;
          
          // Calculate productivity score (completion rate weighted by task complexity)
          final avgComplexity = complexityByUser[userId]! / total;
          final productivityScore = completionRate + (avgComplexity * 5);
          
          return StockComparison(
            symbol: 'User $userId',
            price: productivityScore, // Enhanced productivity score
            change: completed.toDouble(), // Number completed
            changePercent: completionRate, // Completion percentage
          );
        }).toList();
        
        // Sort by productivity score for better visualization
        result.sort((a, b) => b.price.compareTo(a.price));
        
        // Ensure we have at least some data
        if (result.isEmpty) {
          return _getFallbackStockComparison();
        }
        
        return result;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error fetching todos data: $e');
      return _getFallbackStockComparison();
    }
  }

  // Helper method to get colors for different data points
  static Color _getColorForIndex(int index) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.amber,
      Colors.cyan,
    ];
    return colors[index % colors.length];
  }

  // Fallback data methods for when API fails
  static List<TimeSeriesData> _getFallbackStockData() {
    return List.generate(30, (index) {
      return TimeSeriesData(
        date: DateTime.now().subtract(Duration(days: 29 - index)),
        closePrice: 150.0 + (index * 2.5) + (index % 3 * 5),
      );
    });
  }

  static List<PortfolioData> _getFallbackPortfolioData() {
    return [
      PortfolioData(name: 'Tech', value: 35.5, color: Colors.blue),
      PortfolioData(name: 'Finance', value: 25.3, color: Colors.green),
      PortfolioData(name: 'Healthcare', value: 22.7, color: Colors.orange),
      PortfolioData(name: 'Energy', value: 16.5, color: Colors.red),
    ];
  }

  static List<RevenueData> _getFallbackRevenueData() {
    return [
      RevenueData(quarter: 'Q1 2024', revenue: 250.5),
      RevenueData(quarter: 'Q2 2024', revenue: 280.2),
      RevenueData(quarter: 'Q3 2024', revenue: 320.1),
      RevenueData(quarter: 'Q4 2024', revenue: 350.8),
    ];
  }

  static List<StockComparison> _getFallbackStockComparison() {
    return [
      StockComparison(symbol: 'AAPL', price: 175.43, change: 2.34, changePercent: 1.35),
      StockComparison(symbol: 'GOOGL', price: 2841.23, change: -15.67, changePercent: -0.55),
      StockComparison(symbol: 'MSFT', price: 378.91, change: 5.23, changePercent: 1.40),
      StockComparison(symbol: 'AMZN', price: 3456.78, change: 12.45, changePercent: 0.36),
      StockComparison(symbol: 'TSLA', price: 234.56, change: -8.90, changePercent: -3.65),
    ];
  }

  // Alias methods for backward compatibility
  static Future<List<PortfolioData>> fetchPortfolioData() => fetchForexPortfolio();
  static Future<List<RevenueData>> fetchQuarterlyRevenue() => fetchCryptoQuarterly();
}