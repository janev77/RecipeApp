import 'package:flutter/material.dart';
import 'package:lab_2/models/meal_model.dart';
import 'package:lab_2/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        // color: Colors.grey.shade200,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.green.shade500, width: 3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 3 / 2,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Stack(
                    children: <Widget>[

                      Image.network(
                        meal.img,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                      Container(
                        // width: 40,
                        // height: 40,
                        // color: Colors.white,
                        color: Colors.black.withValues(alpha: 0.3),
                        alignment: Alignment.topRight,
                        child: IconButton(
                          onPressed: () {
                            final wishlist = Provider.of<WishlistProvider>(context, listen: false);

                            if (wishlist.isInWishlist(meal)) {
                              wishlist.removeMeal(meal);
                            } else {
                              wishlist.addMeal(meal);
                            }
                          },
                          icon: Consumer<WishlistProvider>(
                            builder: (context, wishlist, child) {
                              final isFav = wishlist.isInWishlist(meal);
                              return Icon(
                                isFav ? Icons.favorite : Icons.favorite_border_outlined,
                                color: isFav ? Colors.red : Colors.white,
                                size: 30,
                              );
                            },
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
              ),


              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    meal.name,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              Divider(),
              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/recipe", arguments: meal);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text("View recipe", style: TextStyle(fontWeight: FontWeight.bold),),
              ),


            ],
          ),
        ),
      ),
    );
  }

  void addToWishlist() {
    //TO

  }
}
