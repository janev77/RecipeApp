import 'package:flutter/material.dart';
import 'package:lab_2/models/meal_model.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Meal> _wishlist = [];

  List<Meal> get wishlist => _wishlist;

  void addMeal(Meal meal) {
    if (!_wishlist.any((m) => m.id == meal.id)) {
      _wishlist.add(meal);
      notifyListeners();
    }
  }

  void removeMeal(Meal meal) {
    _wishlist.removeWhere((m) => m.id == meal.id);
    notifyListeners();
  }

  bool isInWishlist(Meal meal) {
    return _wishlist.any((m) => m.id == meal.id);
  }
}
