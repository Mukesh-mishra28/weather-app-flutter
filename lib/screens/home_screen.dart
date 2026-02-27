import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wheather_app/providers/weather_provider.dart';
import 'package:wheather_app/widgets/search_bar.dart';
import 'package:wheather_app/widgets/settings_button.dart';
import 'package:wheather_app/widgets/recent_city_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});
  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<WeatherProvider>(context, listen: false);
      provider.loadWeather("Delhi");
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.currentWeather;

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                ///  search bar and setting icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SearchBarWidget(width: width),
                    SettingsButton(width: width),
                  ],
                ),

                SizedBox(height: height * 0.02),

                if (provider.isLoading)
                  Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                if (!provider.isLoading && provider.errorMessage != null)
                  Expanded(
                    child: Center(
                      child: Text(
                        provider.errorMessage!,
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),

                /// main weather Details
                if (!provider.isLoading && weather != null)
                  Expanded(
                    child: Column(
                      children: [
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

                        SizedBox(height: height * 0.055),

                        ///  Recent Search
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Recent Searches",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.052,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.018),

                        /// Search List
                        Expanded(
                          child: provider.recentCities.isEmpty
                              ? Center(
                            child: Text(
                              "No recent searches",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: width * 0.045,
                              ),
                            ),
                          )
                              : ListView.builder(
                            itemCount: provider.recentCities.length,
                            itemBuilder: (_, index) {
                              return RecentCityTile(
                                city: provider.recentCities[index],
                                width: width,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}