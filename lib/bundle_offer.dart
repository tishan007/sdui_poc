import 'package:flutter/material.dart';
import 'sdui_renderer.dart'; // path adjust as needed

class BundleOfferPage extends StatefulWidget {
  final Map<String, dynamic> jsonData;

  const BundleOfferPage({required this.jsonData, super.key});

  @override
  State<BundleOfferPage> createState() => _BundleOfferPageState();
}

class _BundleOfferPageState extends State<BundleOfferPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bundle Offers")),
      body: Center(
        child: SDUIRenderer(json: widget.jsonData),
      ),
    );
  }
}
