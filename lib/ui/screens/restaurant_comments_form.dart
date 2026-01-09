// YOUR CODE
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

List ratingNumbers = [0, 1, 2, 3, 4, 5];

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int _selectedRatingNumber = 0;
  final _commentController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    // Dispose the controlers
    _commentController.dispose();
  }

  void onCreate() {
    if (_formKey.currentState!.validate()) {
      RestaurantComment newComment = RestaurantComment(
        stars: _selectedRatingNumber!,
        feedback: _commentController.text,
      );
      Navigator.pop<RestaurantComment>(context, newComment);
    }
  }

  String? validateComment(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your feedback";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Text("How was your dinner?", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            DropdownButtonFormField(
              initialValue: 0,
              items: ratingNumbers.map<DropdownMenuItem>((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value.toString()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedRatingNumber = value;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: validateComment,
              controller: _commentController,
              maxLength: 50,
              decoration: InputDecoration(label: Text("Any Feedback")),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onCreate, child: Text("submit")),
          ],
        ),
      ),
    );
  }
}
