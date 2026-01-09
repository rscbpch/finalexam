import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final feedbackController = TextEditingController();
  // final ratingController =
  Rating? selectedRating;

  void comment() {
    final feedback = feedbackController.text.trim();
    // int rating = selectedRating.ratingNumber;

    // final newComment = RestaurantComment(stars: selectedRating, feedback: feedback);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
      child: Column(
        children: [
          TextField(
            controller: feedbackController,
            decoration: const InputDecoration(labelText: 'Any feedback?'),
            maxLength: 50,
          ),
          DropdownButtonFormField<Rating>(
            hint: const Text('Add rating'),
            initialValue: selectedRating,
            isExpanded: true,
            items: Rating.values.map((r) => DropdownMenuItem(value: r, child: Text(r.ratingNumber.toString()))).toList(),
            onChanged: (val) {
              setState(() {
                selectedRating = val;
              });
            },
          ),
          ElevatedButton(onPressed: comment, child: const Text('Comment')),
        ],
      ),
    );
  }
}
