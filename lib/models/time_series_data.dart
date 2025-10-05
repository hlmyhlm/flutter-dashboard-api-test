// lib/models/time_series_data.dart

// A data model class to represent a single data point from the stock API.
class TimeSeriesData {
  // 'final' means these properties cannot be changed after the object is created.
  final DateTime date;
  final double closePrice;

  // The constructor for creating an instance of TimeSeriesData.
  TimeSeriesData({required this.date, required this.closePrice});

  // A 'factory constructor' is used to implement a constructor that doesn't
  // always create a new instance of its class. Here, we use it to create a
  // TimeSeriesData object by parsing a JSON map.
  factory TimeSeriesData.fromApiJson(String dateString, Map<String, dynamic> json) {
    return TimeSeriesData(
      // The API provides the date as a string, so we parse it into a DateTime object.
      date: DateTime.parse(dateString),
      // The API provides the closing price as a string (e.g., "170.5000"),
      // so we must parse it into a double for use in the chart.
      closePrice: double.parse(json['4. close']),
    );
  }
}