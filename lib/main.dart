import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sdui_poc/bundle_offer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final jsonData = await loadJsonFromAsset(); // load before runApp

  runApp(MyApp(jsonData: jsonData));
}

Future<Map<String, dynamic>> loadJsonFromAsset() async {
  String jsonString =
      await rootBundle.loadString('assets/jsons/bundle_offer.json');
  return jsonDecode(jsonString);
}

class MyApp extends StatelessWidget {
  final Map<String, dynamic> jsonData;

  const MyApp({required this.jsonData, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Joy Volanath',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BundleOfferPage(jsonData: jsonData),
    );
  }
}
