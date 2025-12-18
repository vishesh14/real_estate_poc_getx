import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:real_estate_poc/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async{
   WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://tnvumrxofivivqwdlyxb.supabase.co",
    anonKey: "sb_secret_hLNMNa_C4wJZ40vbw_0qvA_ICKJPSQQ",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  HomePage(roomCode: "room_123"),
    );
  }
}



class TestDataScreen extends StatefulWidget {
  const TestDataScreen({super.key});

  @override
  _TestDataScreenState createState() => _TestDataScreenState();
}

class _TestDataScreenState extends State<TestDataScreen> {
  String nameText = "Loading...";

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final url = Uri.parse(
      "https://tnvumrxofivivqwdlyxb.supabase.co/rest/v1/test_data",
    );

    final response = await http.get(
      url,
      headers: {
        "apikey": "sb_secret_hLNMNa_C4wJZ40vbw_0qvA_ICKJPSQQ",   // your anon or service key
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      setState(() {
        nameText = data[0]["name"];
      });
    } else {
      setState(() {
        nameText = "Error: ${response.statusCode}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Supabase Test Data")),
      body: Center(
        child: Text(
          nameText,
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
