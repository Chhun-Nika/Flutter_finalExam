// YOUR CODE
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:final_exam/ui/widgets/comment_tile.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void onCreate() async {
    RestaurantComment? newComment =
        await showModalBottomSheet<RestaurantComment>(
          context: context,
          builder: (context) {
            return RestaurantCommentsForm();
          },
        );
    if (newComment != null) {
      setState(() {
        widget.restaurant.comments.add(newComment);
      });
    }
  }

  

  @override
  Widget build(BuildContext context) {
    Widget comments = const Center(child: Text("No comment yet"),);
    if(widget.restaurant.comments.isNotEmpty) {
      comments = ListView.builder(
        itemCount: widget.restaurant.comments.length,
              itemBuilder: (context, index) =>
                  CommentTile(cmt: widget.restaurant.comments[index]),
            );
    }
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              color: Colors.lightBlueAccent,
              child: Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(widget.restaurant.name, style: TextStyle(fontSize: 28)),
                  Text(widget.restaurant.address),
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RestaurantTypeChip(
                        restuarantType: widget.restaurant.type,
                      ),
                      StarsChip(rate: widget.restaurant.averageRating()),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(child: comments)
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onCreate,
        backgroundColor: Colors.lightBlueAccent,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
