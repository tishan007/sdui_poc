import 'package:flutter/material.dart';

class BundleDetails extends StatefulWidget {
  final String title;
  const BundleDetails({required this.title, super.key});

  @override
  State<BundleDetails> createState() => _BundleDetailsState();
}

class _BundleDetailsState extends State<BundleDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Container(
        color: Colors.blue,
        child: const Center(
          child: Text("Bundle Details"),
        ),
      ),
    );
  }
}
