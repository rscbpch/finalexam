import 'package:final_exam/ui/widgets/restaurant_card.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  final List<Restaurant> restaurants;
  
  const RestaurantsView({super.key, required this.restaurants});

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked, 
                  onChanged:(value) {
                  setState(() {
                    
                  });
                  }
                ),
                Text('Show only Khmer food')
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurants.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsGeometry.only(top: 10, bottom: 10),
                    child: RestaurantCard(restaurant: widget.restaurants[index]),
                  );
                }
              ),
            )
          ],
        ),
      )
    );
  }
}
 