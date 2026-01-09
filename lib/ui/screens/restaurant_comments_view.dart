import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void _onAddComment() {
    setState(() {
      
    });
  }

  void _openCommentModal(BuildContext context) {
    showModalBottomSheet(
      context: context, 
      builder: (context) {
        return RestaurantCommentsForm();
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.of(context).maybePop(), icon: Icon(Icons.arrow_back)),
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              color: Colors.blue,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(widget.restaurant.name, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400)),
                    Text(widget.restaurant.address),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StarsChip(restaurantComment: widget.restaurant.comments.first),
                        SizedBox(width: 10),
                        RestaurantTypeChip(restaurant: widget.restaurant),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurant.comments.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsetsGeometry.only(top: 10, left: 8, right: 8),
                  child: Commenttile(comment: widget.restaurant.comments[index])
                );
              },
            ),
          ),
          Row( 
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: () => _openCommentModal(context), 
                child: Icon(Icons.add),
              ),
            ]
          )
        ],
      ),
    );
  }
}

class Commenttile extends StatelessWidget {
  final RestaurantComment comment;

  const Commenttile({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(comment.feedback),
      trailing: Text(comment.stars.toString()),
      tileColor: Colors.grey[200],
    );
  }
}
