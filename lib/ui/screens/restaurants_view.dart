import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/widgets/restuarant_card.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isCheck = false;
  void onChanged(bool? newValue) {
    setState(() {
      isCheck = newValue!;
    });
  }

  List<Restaurant> get khmerResaturant {
    List<Restaurant> results = [];
    if (isCheck == true) {
      for (Restaurant r in widget.restaurants) {
        if (r.type == RestaurantType.khmer) {
          results.add(r);
        }
      }
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(value: isCheck, onChanged: onChanged),
                Text("Show only KHMER Restaurants"),
              ],
            ),
            Expanded(
              child: isCheck ? ListView.builder(
                itemCount: khmerResaturant.length,
                itemBuilder: (context, index) =>
                    RestuarantCard(resturant: khmerResaturant[index]),
              ) : ListView.builder(
                itemCount: widget.restaurants.length,
                itemBuilder: (context, index) =>
                    RestuarantCard(resturant: widget.restaurants[index]),
              ),
            ),
          ],
        ),
      ), // YOUR CODE
    );
  }
}
