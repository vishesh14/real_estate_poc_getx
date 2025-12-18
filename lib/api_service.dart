import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:real_estate_poc/property.dart';

Future<List<Property>> fetchProperties() async {
  final response = await http.get(
    Uri.parse("https://tnvumrxofivivqwdlyxb.supabase.co/rest/v1/properties"),
    headers: {
      "apikey": "sb_secret_hLNMNa_C4wJZ40vbw_0qvA_ICKJPSQQ",
    },
  );

  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((json) => Property.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load properties');
  }
}
