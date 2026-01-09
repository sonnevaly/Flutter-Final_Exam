import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  State<RestaurantCommentsForm> createState() =>
      _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int stars = 0;
  final TextEditingController controller = TextEditingController();
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("How was your dinner?", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          DropdownButton<int>(
            value: stars,
            isExpanded: true,
            items: List.generate(
              6,
              (i) => DropdownMenuItem(
                value: i,
                child: Text(i.toString()),
              ),
            ),
            onChanged: (v) {
              setState(() {
                stars = v!;
              });
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller,
            maxLength: 50,
            decoration: InputDecoration(
              hintText: "Any feedback?",
              hintStyle: TextStyle(color: showError ? Colors.red : null),
              errorText: showError ? "Enter your feedback" : null,
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: showError ? Colors.red : Colors.grey,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: showError ? Colors.red : Colors.blue,
                ),
              ),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isEmpty) {
                  setState(() {
                    showError = true;
                  });
                  return;
                }

                widget.restaurant.comments.add(
                  RestaurantComment(
                    stars: stars,
                    feedback: controller.text.trim(),
                  ),
                );

                Navigator.pop(context);
              },
              child: const Text("Comment"),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
