import 'package:final_exam/models/restaurant_comment.dart';

import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  List<RestaurantComment> comments = [];
  
  Restaurant({required this.name, required this.address, required this.type});

  double averageRating () {
    double total = 0;
    for (RestaurantComment r in comments) {
      total += r.stars.toDouble();
    }
    return total / comments.length;
  }
  
}
