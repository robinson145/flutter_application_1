import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';


class HeatIndexScreen extends StatefulWidget {
  const HeatIndexScreen({super.key});

  @override
  State<HeatIndexScreen> createState() => _HeatIndexScreenState();
}

class _HeatIndexScreenState extends State<HeatIndexScreen> {
  bool _isLoading = true;
  Map<String, dynamic>? _weatherData;
  String _errorMessage = '';
  double _highestHeatIndex = 0.0;
  List<Map<String, dynamic>> _hourlyForecast = [];
  List<Map<String, dynamic>> _weeklyHistory = [];

  // Oas, Albay coordinates
  final double oasLat = 13.2562;
  final double oasLng = 123.4891;

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  Future<void> _fetchWeatherData() async {
    try {
      // Using Open-Meteo API (free, no key needed)
      final response = await http.get(
        Uri.parse(
          'https://api.open-meteo.com/v1/forecast?'
          'latitude=$oasLat&longitude=$oasLng'
          '&current=temperature_2m,relative_humidity_2m,apparent_temperature'
          '&hourly=temperature_2m,relative_humidity_2m,apparent_temperature'
          '&daily=temperature_2m_max,temperature_2m_min,apparent_temperature_max'
          '&timezone=Asia/Manila&forecast_days=7',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _weatherData = data;
          _calculateHeatIndex(data);
          _parseHourlyForecast(data);
          _parseWeeklyHistory(data);
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to fetch weather data';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  void _calculateHeatIndex(Map<String, dynamic> data) {
    final current = data['current'];
    double temp = current['temperature_2m']?.toDouble() ?? 0;
    double humidity = current['relative_humidity_2m']?.toDouble() ?? 0;

    // Calculate heat index using Steadman's formula
    double hi = _calculateSteadmanHeatIndex(temp, humidity);
    _highestHeatIndex = hi;

    // Check daily max for highest
    final daily = data['daily'];
    if (daily != null && daily['apparent_temperature_max'] != null) {
      List<dynamic> maxTemps = daily['apparent_temperature_max'];
      for (var t in maxTemps) {
        double tempVal = t?.toDouble() ?? 0;
        if (tempVal > _highestHeatIndex) {
          _highestHeatIndex = tempVal;
        }
      }
    }
  }

  double _calculateSteadmanHeatIndex(double tempC, double humidity) {
    // Convert to Fahrenheit for calculation
    double tempF = (tempC * 9 / 5) + 32;
    
    // Simple heat index approximation
    double hi = -42.379 + 
        2.04901523 * tempF + 
        10.14333127 * humidity - 
        0.22475541 * tempF * humidity - 
        6.83783 * math.pow(10, -3) * math.pow(tempF, 2) - 
        5.481717 * math.pow(10, -2) * math.pow(humidity, 2) + 
        1.22874 * math.pow(10, -3) * math.pow(tempF, 2) * humidity + 
        8.5282 * math.pow(10, -4) * tempF * math.pow(humidity, 2) - 
        1.99 * math.pow(10, -6) * math.pow(tempF, 2) * math.pow(humidity, 2);

    // Convert back to Celsius
    return (hi - 32) * 5 / 9;
  }

  void _parseHourlyForecast(Map<String, dynamic> data) {
    final hourly = data['hourly'];
    if (hourly == null) return;

    List<dynamic> times = hourly['time'] ?? [];
    List<dynamic> temps = hourly['temperature_2m'] ?? [];
    List<dynamic> humidities = hourly['relative_humidity_2m'] ?? [];
    List<dynamic> feelsLike = hourly['apparent_temperature'] ?? [];

    _hourlyForecast = [];
    for (int i = 0; i < times.length && i < 24; i += 3) {
      _hourlyForecast.add({
        'time': times[i],
        'temp': temps[i]?.toDouble() ?? 0,
        'humidity': humidities[i]?.toDouble() ?? 0,
        'feelsLike': feelsLike[i]?.toDouble() ?? 0,
        'heatIndex': _calculateSteadmanHeatIndex(
          temps[i]?.toDouble() ?? 0,
          humidities[i]?.toDouble() ?? 0,
        ),
      });
    }
  }

  void _parseWeeklyHistory(Map<String, dynamic> data) {
    final daily = data['daily'];
    if (daily == null) return;

    List<dynamic> dates = daily['time'] ?? [];
    List<dynamic> maxTemps = daily['temperature_2m_max'] ?? [];
    List<dynamic> minTemps = daily['temperature_2m_min'] ?? [];
    List<dynamic> maxFeelsLike = daily['apparent_temperature_max'] ?? [];

    _weeklyHistory = [];
    for (int i = 0; i < dates.length; i++) {
      _weeklyHistory.add({
        'date': dates[i],
        'maxTemp': maxTemps[i]?.toDouble() ?? 0,
        'minTemp': minTemps[i]?.toDouble() ?? 0,
        'maxHeatIndex': maxFeelsLike[i]?.toDouble() ?? 0,
      });
    }
  }

  String _getHeatIndexCategory(double heatIndex) {
    if (heatIndex < 27) return "Comfortable";
    if (heatIndex < 32) return "Caution";
    if (heatIndex < 41) return "Extreme Caution";
    if (heatIndex < 54) return "Danger";
    return "Extreme Danger";
  }

  Color _getHeatIndexColor(double heatIndex) {
    if (heatIndex < 27) return Colors.green;
    if (heatIndex < 32) return Colors.yellow.shade700;
    if (heatIndex < 41) return Colors.orange;
    if (heatIndex < 54) return Colors.red;
    return Colors.purple;
  }

  IconData _getHeatIndexIcon(double heatIndex) {
    if (heatIndex < 27) return Icons.thermostat;
    if (heatIndex < 32) return Icons.wb_sunny;
    if (heatIndex < 41) return Icons.warning;
    if (heatIndex < 54) return Icons.dangerous;
    return Icons.local_fire_department;
  }

  String _formatTime(String isoTime) {
    DateTime dt = DateTime.parse(isoTime);
    return DateFormat('h a').format(dt);
  }

  String _formatDate(String isoDate) {
    DateTime dt = DateTime.parse(isoDate);
    return DateFormat('EEE, MMM d').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Oas Heat Index Monitor"),
        backgroundColor: Colors.deepOrange[800],
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() => _isLoading = true);
              _fetchWeatherData();
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.deepOrange),
                  SizedBox(height: 16),
                  Text("Fetching weather data for Oas, Albay..."),
                ],
              ),
            )
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 60, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(_errorMessage),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _errorMessage = '';
                            _isLoading = true;
                          });
                          _fetchWeatherData();
                        },
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // LOCATION HEADER
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.deepOrange[700]!, Colors.orange[600]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on, color: Colors.white, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Oas, Albay",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Lat: ${oasLat.toStringAsFixed(4)}, Lng: ${oasLng.toStringAsFixed(4)}",
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.8),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // CURRENT HEAT INDEX CARD
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: _getHeatIndexColor(_highestHeatIndex).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _getHeatIndexColor(_highestHeatIndex).withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _getHeatIndexIcon(_highestHeatIndex),
                                  size: 48,
                                  color: _getHeatIndexColor(_highestHeatIndex),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Current Heat Index",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    Text(
                                      "${_highestHeatIndex.toStringAsFixed(1)}°C",
                                      style: TextStyle(
                                        fontSize: 48,
                                        fontWeight: FontWeight.bold,
                                        color: _getHeatIndexColor(_highestHeatIndex),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _getHeatIndexColor(_highestHeatIndex).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _getHeatIndexCategory(_highestHeatIndex).toUpperCase(),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: _getHeatIndexColor(_highestHeatIndex),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // CURRENT CONDITIONS GRID
                      Row(
                        children: [
                          _buildConditionCard(
                            "Temperature",
                            "${_weatherData?['current']?['temperature_2m']?.toStringAsFixed(1) ?? '--'}°C",
                            Icons.thermostat,
                            Colors.orange,
                          ),
                          const SizedBox(width: 12),
                          _buildConditionCard(
                            "Humidity",
                            "${_weatherData?['current']?['relative_humidity_2m']?.toStringAsFixed(0) ?? '--'}%",
                            Icons.water_drop,
                            Colors.blue,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildConditionCard(
                            "Feels Like",
                            "${_weatherData?['current']?['apparent_temperature']?.toStringAsFixed(1) ?? '--'}°C",
                            Icons.accessibility_new,
                            Colors.purple,
                          ),
                          const SizedBox(width: 12),
                          _buildConditionCard(
                            "Highest Today",
                            "${_highestHeatIndex.toStringAsFixed(1)}°C",
                            Icons.trending_up,
                            Colors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // HOURLY FORECAST
                      const Text(
                        "Hourly Heat Index Forecast",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 140,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _hourlyForecast.length,
                          itemBuilder: (context, index) {
                            final hour = _hourlyForecast[index];
                            return Container(
                              width: 100,
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _getHeatIndexColor(hour['heatIndex']).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _getHeatIndexColor(hour['heatIndex']).withValues(alpha: 0.3),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _formatTime(hour['time']),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Icon(
                                    _getHeatIndexIcon(hour['heatIndex']),
                                    color: _getHeatIndexColor(hour['heatIndex']),
                                    size: 24,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "${hour['heatIndex'].toStringAsFixed(0)}°",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: _getHeatIndexColor(hour['heatIndex']),
                                    ),
                                  ),
                                  Text(
                                    "${hour['temp'].toStringAsFixed(0)}°C",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 30),

                      // WEEKLY HISTORY
                      const Text(
                        "7-Day Heat Index History",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._weeklyHistory.map((day) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: _getHeatIndexColor(day['maxHeatIndex']).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  _getHeatIndexIcon(day['maxHeatIndex']),
                                  color: _getHeatIndexColor(day['maxHeatIndex']),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _formatDate(day['date']),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Max: ${day['maxTemp'].toStringAsFixed(1)}°C | Min: ${day['minTemp'].toStringAsFixed(1)}°C",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "${day['maxHeatIndex'].toStringAsFixed(1)}°C",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: _getHeatIndexColor(day['maxHeatIndex']),
                                    ),
                                  ),
                                  Text(
                                    _getHeatIndexCategory(day['maxHeatIndex']),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),

                      const SizedBox(height: 20),

                      // HEAT INDEX SCALE REFERENCE
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Heat Index Scale",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildScaleItem("Comfortable", "< 27°C", Colors.green),
                            _buildScaleItem("Caution", "27-32°C", Colors.yellow.shade700),
                            _buildScaleItem("Extreme Caution", "32-41°C", Colors.orange),
                            _buildScaleItem("Danger", "41-54°C", Colors.red),
                            _buildScaleItem("Extreme Danger", "> 54°C", Colors.purple),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
    );
  }

  Widget _buildConditionCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                color: color.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScaleItem(String label, String range, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Text(
            range,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}