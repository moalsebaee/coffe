import 'package:flutter/material.dart';

class CoffeeDetailsArgs {
  const CoffeeDetailsArgs({
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });

  final String image;
  final String name;
  final String description;
  final String price;

  static String normalizeAssetImage(String? image) {
    const fallback = 'assets/coffe.png';

    if (image == null || image.trim().isEmpty) {
      return fallback;
    }

    final normalized = image.trim();

    if (normalized == 'assets/coffe.png') {
      return fallback;
    }

    return normalized;
  }

  static String asString(dynamic value, {required String fallback}) {
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    return fallback;
  }

  static Map<String, dynamic> safeRouteArgs(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args is Map<String, dynamic>) {
      return args;
    }

    if (args is Map) {
      return Map<String, dynamic>.from(args);
    }

    return {};
  }

  factory CoffeeDetailsArgs.fromRoute(BuildContext context) {
    final routeArgs = safeRouteArgs(context);

    return CoffeeDetailsArgs(
      image: normalizeAssetImage(routeArgs['image']),
      name: asString(routeArgs['name'], fallback: 'SIGNATURE COFFEE'),
      description: asString(routeArgs['description'], fallback: 'Cappuccino'),
      price: asString(routeArgs['price'], fallback: '\$4.50'),
    );
  }
}
