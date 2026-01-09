// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import '../theme.dart';
import 'restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: Text(r.name),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.main,
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => RestaurantCommentsForm(restaurant: r),
          );
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(r.name, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 4),
                Text(r.address),
                const SizedBox(height: 8),
                Row(
                  children: [
                    StarsChip(stars: r.averageStars),
                    const SizedBox(width: 8),
                    RestaurantTypeChip(type: r.type),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: r.comments.isEmpty
                ? const Center(child: Text("No comments yet"))
                : ListView.builder(
                    itemCount: r.comments.length,
                    itemBuilder: (context, index) {
                      final c = r.comments[index];
                      return ListTile(
                        leading:
                            const Icon(Icons.star, color: Colors.orange),
                        title: Text(c.stars.toString()),
                        subtitle: Text(c.feedback),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
