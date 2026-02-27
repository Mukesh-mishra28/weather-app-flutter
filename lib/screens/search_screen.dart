import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'weather_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController controller = TextEditingController();
  List<Map<String, String>> suggestions = [];
  bool isSearching = false;

  /// Search API call
  void search(String query) async {
    if (query.isEmpty) {
      setState(() => suggestions = []);
      return;
    }

    setState(() => isSearching = true);

    final provider = Provider.of<WeatherProvider>(context, listen: false);
    final result = await provider.searchCities(query);

    if (!mounted) return;

    setState(() {
      suggestions = result;
      isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final width = size.width;
    final height = size.height;

    final fontLarge = width * 0.055;
    final fontMedium = width * 0.045;
    final fontSmall = width * 0.038;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.015,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Back button
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: width * 0.065,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: height * 0.02),

              /// Search input
              Container(
                height: height * 0.065,
                padding: EdgeInsets.symmetric(horizontal: width * 0.045),
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  controller: controller,
                  autofocus: true,
                  onChanged: search,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontMedium,
                  ),
                  decoration: InputDecoration(
                    hintText: "Search for a city...",
                    hintStyle: TextStyle(
                      color: Colors.white54,
                      fontSize: fontSmall,
                    ),
                    border: InputBorder.none,
                    icon: Icon(
                      Icons.search,
                      color: Colors.white54,
                      size: width * 0.06,
                    ),
                  ),
                ),
              ),

              SizedBox(height: height * 0.03),

              /// Search results
              Expanded(
                child: isSearching
                    ? Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                )
                    : suggestions.isEmpty
                    ? Center(
                  child: Text(
                    "No results",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: fontMedium,
                    ),
                  ),
                )
                    : ListView.builder(
                  itemCount: suggestions.length,
                  itemBuilder: (context, index) {
                    final city = suggestions[index];

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        city["display"]!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: fontLarge,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                        onTap: () async {
                          final cityName = city["name"]!;

                          // Take navigator BEFORE async gap
                          final navigator = Navigator.of(context);

                          final provider = Provider.of<WeatherProvider>(
                            context,
                            listen: false,
                          );

                          await provider.loadWeather(cityName);

                          if (!mounted) return;

                          navigator.pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => WeatherDetailsScreen(cityName: cityName),
                            ),
                          );
                        },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}