import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'weather_controller.dart';

class WeatherPage extends StatelessWidget {
  final WeatherController controller = Get.put(WeatherController());
  final TextEditingController cityController = TextEditingController();

  WeatherPage({super.key});

  String getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case 'rain':
        return '🌧️';
      case 'clouds':
        return '☁️';
      case 'clear':
        return '☀️';
      case 'snow':
        return '❄️';
      case 'thunderstorm':
        return '⛈️';
      default:
        return '🌈';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFece9e6), Color(0xFFffffff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fixed App Title
                const Text(
                  'Weather App',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 20),

                // Scrollable content to prevent overflow
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Current Weather Card
                        Obx(() {
                          return controller.temperature.value == ''
                              ? const CircularProgressIndicator(
                                  color: Colors.black54,
                                )
                              : Container(
                                  padding: const EdgeInsets.all(30),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.95),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        getWeatherIcon(
                                          controller.weatherMain.value,
                                        ),
                                        style: const TextStyle(fontSize: 70),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        controller.city.value,
                                        style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        '${controller.temperature}°C',
                                        style: const TextStyle(
                                          fontSize: 50,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        controller
                                                .description
                                                .value
                                                .capitalizeFirst ??
                                            '',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                        }),

                        const SizedBox(height: 30),

                        // Search Bar
                        TextField(
                          controller: cityController,
                          decoration: InputDecoration(
                            hintText: 'Enter city name',
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(40),
                              borderSide: BorderSide.none,
                            ),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                if (cityController.text.trim().isNotEmpty) {
                                  controller.searchCity(
                                    cityController.text.trim(),
                                  );
                                  FocusScope.of(context).unfocus();
                                }
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '5-Day Forecast',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Forecast Cards: fixed height & smaller card width
                        SizedBox(
                          height: 120,
                          child: Obx(() {
                            return controller.forecast.isEmpty
                                ? const Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.black54,
                                    ),
                                  )
                                : ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.only(left: 6),
                                    itemCount: controller.forecast.length,
                                    itemBuilder: (context, index) {
                                      final item = controller.forecast[index];
                                      final date = DateFormat(
                                        'E',
                                      ).format(DateTime.parse(item['date']));
                                      final icon = getWeatherIcon(item['main']);
                                      final temp = item['temp']
                                          .round()
                                          .toString();

                                      return Container(
                                        width: 80, // SMALLER width
                                        margin: EdgeInsets.only(
                                          right:
                                              index ==
                                                  controller.forecast.length - 1
                                              ? 0
                                              : 8,
                                        ),
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.9),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              date,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              icon,
                                              style: const TextStyle(
                                                fontSize: 24,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              '$temp°C',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                          }),
                        ),
                      ],
                    ),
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
