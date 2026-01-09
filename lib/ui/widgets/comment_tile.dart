import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class CommentTile extends StatelessWidget{
  final RestaurantComment cmt;
  const CommentTile({super.key, required this.cmt});
  @override
  Widget build(BuildContext context) {
    return Card(color: Colors.grey[300],child: ListTile(title: Text(cmt.feedback), trailing: Text(cmt.stars.toString()),));
  }
}