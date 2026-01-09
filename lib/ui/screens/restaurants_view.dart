import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import '../theme.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    final list = onlyKhmer
        ? widget.restaurants.where((r) => r.type == khmer).toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: onlyKhmer,
                onChanged: (v) {
                  setState(() {
                    onlyKhmer = v!;
                  });
                },
              ),
              const Text("Show only Khmer restaurants"),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final r = list[index];
                return ListTile(
                  title: Text(r.name),
                  subtitle: Row(
                    children: [
                      StarsChip(stars: r.averageStars),
                      const SizedBox(width: 8),
                      RestaurantTypeChip(type: r.type),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            RestaurantCommentsView(restaurant: r),
                      ),
                    ).then((_) {
                      setState(() {});
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
