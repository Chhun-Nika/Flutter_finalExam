// Widget to disaply a restaurant type chip
import 'package:final_exam/models/restaurant_type.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final RestaurantType restuarantType;
  const RestaurantTypeChip({super.key, required this.restuarantType});
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(restuarantType.name.toUpperCase()),
      backgroundColor: restuarantType.color,
    );
  }
}
