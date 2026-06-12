import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/car.dart';

class CarApiService {
  const CarApiService();

  Future<List<Car>> fetchCars() async {
    try {
      final response = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/posts'))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) return [];
    } catch (_) {}
    return [];
  }

  Future<double?> fetchUsdToMruRate() async {
    try {
      final response = await http
          .get(Uri.parse('https://open.er-api.com/v6/latest/USD'))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final rates = data['rates'] as Map<String, dynamic>?;
        return (rates?['MRO'] as num?)?.toDouble();
      }
    } catch (_) {}
    return null;
  }
}