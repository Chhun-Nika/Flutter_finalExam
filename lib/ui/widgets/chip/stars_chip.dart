// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget{
  // compute the average rate
  final double rate;
  const StarsChip({super.key, required this.rate});
  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(Icons.star),label: Text(rate.isNaN ? "0" : rate.toString()));
  }
}