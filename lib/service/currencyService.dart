// ignore_for_file: file_names

import 'package:http/http.dart' as http;
import 'dart:convert';

class CurrencyService {

  Future<Map<String, dynamic>> fetchCurrencies({
    required String date,
    required String base,
    required String target,
  }) async {
    final url = Uri.parse('https://api.frankfurter.app/$date?from=$base&to=$target');
    final response = await http.get(url);

    if(response.statusCode == 200){
      final data = json.decode(response.body) as Map<String, dynamic>;

      print('Map<String, dynamic> <T>: $data');
      return data;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }

  }
}
