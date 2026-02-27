import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherDetailsScreen extends StatefulWidget {
  final String cityName;

  const WeatherDetailsScreen({super.key, required this.cityName});

  @override
  State<WeatherDetailsScreen> createState() => _WeatherDetailsScreenState();
}

class _WeatherDetailsScreenState extends State<WeatherDetailsScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WeatherProvider>(context, listen: false)
          .loadWeather(widget.cityName);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    final weather = provider.currentWeather;
    final forecast = provider.forecast;

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF7F8BD9),
              Color(0xFF9FAEF0),
              Color(0xFF5F8FCC),
              Color(0xFF3F4B63),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: _buildMainBody(provider, weather, forecast, width, height),
          ),
        ),
      ),
    );
  }

  Widget _buildMainBody(
      WeatherProvider provider,
      dynamic weather,
      dynamic forecast,
      double width,
      double height,
      ) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    if (weather == null) {
      return Center(
        child: Text(
          provider.errorMessage ?? "Unable to load data",
          style: const TextStyle(color: Colors.white, fontSize: 18),
          textAlign: TextAlign.center,
        ),
      );
    }

    return _buildWeatherUI(provider, weather, forecast, width, height);
  }

  Widget _buildWeatherUI(
      WeatherProvider provider,
      dynamic weather,
      dynamic forecast,
      double width,
      double height,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: width * 0.07,
          ),
        ),

        SizedBox(height: height * 0.02),

        Center(
          child: Text(
            weather.cityName,
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.095,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Center(
          child: Text(
            "${provider.convertTemp(weather.temperature).round()}°",
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Center(
          child: Text(
            weather.condition,
            style: TextStyle(
              color: Colors.white70,
              fontSize: width * 0.055,
            ),
          ),
        ),

        SizedBox(height: height * 0.008),

        Center(
          child: Text(
            "H: ${provider.convertTemp(weather.tempMax).round()}°   "
                "L: ${provider.convertTemp(weather.tempMin).round()}°",
            style: TextStyle(
              color: Colors.white70,
              fontSize: width * 0.045,
            ),
          ),
        ),

        SizedBox(height: height * 0.05),

        Text(
          "5-Day Forecast",
          style: TextStyle(
            color: Colors.white,
            fontSize: width * 0.055,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: height * 0.02),

        forecast == null
            ? const Center(
          child: CircularProgressIndicator(color: Colors.white),
        )
            : _buildForecastList(provider, forecast, width),
      ],
    );
  }

  Widget _buildForecastList(
      WeatherProvider provider,
      List forecast,
      double width,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.20),
          ),
        ),

        child: ListView.separated(
          itemCount: forecast.length,
          separatorBuilder: (_, __) => Divider(
            color: Colors.white24,
            thickness: 0.7,
            height: 22,
          ),

          itemBuilder: (_, index) {
            final day = forecast[index];
            final date = _formatDate(day.date);

            final minT = provider.convertTemp(day.minTemp).round();
            final maxT = provider.convertTemp(day.maxTemp).round();

            return _buildForecastRow(day, date, minT, maxT, width);
          },
        ),
      ),
    );
  }

  Widget _buildForecastRow(
      dynamic day,
      String dateLabel,
      int minT,
      int maxT,
      double width,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: width * 0.25,
          child: Text(
            dateLabel,
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        SizedBox(
          width: width * 0.12,
          child: Image.network(
            "https://openweathermap.org/img/wn/${day.icon}@2x.png",
            width: width * 0.12,
            height: width * 0.12,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) {
              return Icon(
                Icons.wb_cloudy,
                color: Colors.white70,
                size: width * 0.10,
              );
            },
          ),
        ),

        Text(
          "$minT°",
          style: TextStyle(
            color: Colors.white70,
            fontSize: width * 0.045,
          ),
        ),
        Container(
          width: width * 0.25,
          height: 6,
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: 0.6,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.yellow, Colors.orange, Colors.red],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),

        Text(
          "$maxT°",
          style: TextStyle(
            color: Colors.white,
            fontSize: width * 0.045,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatDate(String dt) {
    final d = DateTime.parse(dt);
    const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return "${days[d.weekday - 1]}, ${d.day}";
  }
}