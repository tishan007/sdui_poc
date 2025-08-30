import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sdui_poc/bundel_details.dart';

class SDUIRenderer extends StatelessWidget {
  final Map<String, dynamic> json;

  const SDUIRenderer({required this.json, super.key});

  @override
  Widget build(BuildContext context) {
    return _buildWidget(context, json);
  }

  Widget _buildWidget(BuildContext context, Map<String, dynamic> node) {
    switch (node['type']) {
      case 'column':
        /*return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: (node['children'] as List)
              .map<Widget>((child) => _buildWidget(context, child))
              .toList(),
        );*/
        return SizedBox(
          height: 350, // Height of one card (adjust as needed)
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: (node['children'] as List).length,
            itemBuilder: (context, index) {
              final child = (node['children'] as List)[index];
              return SizedBox(
                width:
                    MediaQuery.of(context).size.width / 2.2, // ≈2 cards visible
                child: _buildWidget(context, child),
              );
            },
          ),
        );

      case 'offer_card':
        return _buildOfferCard(context, node);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildOfferCard(BuildContext context, Map<String, dynamic> data) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (data['image'] != null)
            CachedNetworkImage(
              imageUrl: data['image'],
              height: 160,
              width: double.infinity,
              memCacheHeight: 100,
              memCacheWidth: 100,
              placeholder: (context, url) => Container(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
              fit: BoxFit.contain,
            ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['title'] ?? '',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(data['price'] ?? '',
                    style: const TextStyle(color: Colors.green, fontSize: 16)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    /*final route = data['action']?['route'];
                    if (route != null) {
                      Navigator.pushNamed(context, route);
                    }*/
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => BundleDetails(
                                title: data['title'] ?? '',
                              )),
                    );
                  },
                  child: const Text("View Offer"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
