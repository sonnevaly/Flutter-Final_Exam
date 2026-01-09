import 'package:flutter/material.dart';

class RestaurantType {
  final String name;
  final Color color;

  const RestaurantType(this.name, this.color);
}

const khmer = RestaurantType("Khmer", Colors.orange);
const french = RestaurantType("French", Colors.blue);
const italian = RestaurantType("Italian", Colors.green);
const mexican = RestaurantType("Mexican", Colors.red);
const streetfood = RestaurantType("Street Food", Colors.brown);
