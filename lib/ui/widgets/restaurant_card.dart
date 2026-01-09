import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => RestaurantCommentsView(restaurant: restaurant)));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color.fromARGB(255, 197, 196, 196)
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: ListTile(
            title: Text(
              restaurant.name,
              style: TextStyle(),
            ),
            subtitle: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                StarsChip(restaurantComment: restaurant.comments.first),
                SizedBox(width: 10),
                RestaurantTypeChip(restaurant: restaurant)
              ],
            ),
          ),
        ),
      ),
    );
  }
}