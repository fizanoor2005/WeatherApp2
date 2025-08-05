import 'package:flutter/material.dart';
import 'package:project_1/controller/api_manager.dart';

class Page2Provider extends ChangeNotifier {
  var weatherdata;
  TextEditingController controller = TextEditingController(text: "lahore");

  getCityWeather(String city) async {
    // String city = controller.text;
    final data = await ApiManager.getCityWeather(city);
    if (data != null) {
      weatherdata = data;
      notifyListeners();
    }
  }

  // String bottom = 'assets/images/trees.png';
  checkIcon(weather) {
    if (weather == null) {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/clear.png';
    } else if (weather == 'rain') {
      // bottom = 'assets/images/treer.png';
      return 'assets/images/rain.png';
    } else if (weather == 'Clouds') {
      // bottom = 'assets/images/treec.png';
      return 'assets/images/clouds.png';
    } else if (weather == 'Sunny') {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/clear.png';
    } else if (weather == 'thunderstorm') {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/thunder.png';
    } else if (weather == 'smoke') {
      // bottom = 'assets/images/treesm.png';
      return 'assets/images/smoke.png';
    }
    return 'assets/images/clear.png';
  }
}
