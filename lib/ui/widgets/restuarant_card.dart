import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestuarantCard extends StatelessWidget {
  final Restaurant resturant;
  // void onSelected (BuildContext context) async {
  //   await Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantCommentsView()));
  // }
  const RestuarantCard({super.key, required this.resturant});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RestaurantCommentsView(restaurant: resturant,)),
        );
      },
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(resturant.name, style: TextStyle(fontSize: 20)),
            Row(
              spacing: 10,
              children: [
                StarsChip(rate: resturant.averageRating()),
                RestaurantTypeChip(restuarantType: resturant.type),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
