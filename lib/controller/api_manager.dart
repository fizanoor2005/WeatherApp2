import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:project_1/controller/api_endpoints.dart';
import 'package:project_1/controller/credentials.dart';

class ApiManager {
  static getCityWeather(city) async {
    try {
      Uri url = Uri.parse(
        "${ApiEndpoints.baseurl + ApiEndpoints.city + city}&appid=${Credentials.ApiKey}",
      );
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var fresponse = jsonDecode(response.body);
        // print(fresponse);
        return fresponse;
      }
    } catch (e) {
      print("error");
    }
  }
}
 // var url = Uri.parse(
    //   'https:api.openweathermap.org/data/2.5/weather?q=$city&appid=61a7f125e41c31aa1814568aeb0f81f8',
    // );