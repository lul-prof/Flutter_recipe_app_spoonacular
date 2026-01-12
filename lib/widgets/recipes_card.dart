import 'package:flutter/material.dart';
import 'package:recipe_app/screens/recipe_screen.dart';

class RecipesCard extends StatefulWidget {
  const RecipesCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.cookTime,
    required this.servings,
    required this.difficulty,
    required this.rating,
    required this.category,
    required this.ingredients,
    required this.instructions,
  });

  final String title;
  final String imageUrl;
  final int cookTime;
  final int servings;
  final String difficulty;
  final double rating;
  final String category;
  final List<String> ingredients;
  final List<String> instructions;

  @override
  State<RecipesCard> createState() => _RecipesCardState();
}

class _RecipesCardState extends State<RecipesCard> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return RecipeScreen(
                  title: widget.title,
                  imageUrl: widget.imageUrl,
                  cookTime: widget.cookTime,
                  servings: widget.servings,
                  difficulty: widget.difficulty,
                  rating: widget.rating,
                  category: widget.category,
                  ingredients: widget.ingredients,
                  instructions: widget.instructions,
                );
              },
            ),
          );
        },
        child: Center(
          child: Card(
            clipBehavior: Clip.antiAlias,
            elevation: 8.0,
            shadowColor: Colors.orange,
            child: ListView(
              children: [
                Stack(
                  fit: StackFit.loose,
                  clipBehavior: Clip.antiAlias,
                  alignment: Alignment.bottomLeft,
                  children: <Widget>[
                    InkWell(
                      splashColor: Colors.deepOrangeAccent,
                      child: Image.network(
                        widget.imageUrl,
                        fit: BoxFit.scaleDown,
                        errorBuilder: (context, error, stackTrace) {
                          return Stack(
                            children: [
                              Image.asset('assets/images/food_5.png',
                              fit: BoxFit.cover,
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                        onPressed: () {
                          isPressed = !isPressed;
                          isPressed
                              ? showDialog(
                                  barrierColor: Colors.transparent,
                                  useSafeArea: true,
                                  animationStyle: AnimationStyle(
                                    duration: Duration(seconds: 2),
                                  ),
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      backgroundColor: Colors.grey[200],
                                      elevation: 10.0,
                                      title: Text(''),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('Added to Favourites ❤'),
                                        ],
                                      ),
                                      actions: [
                                        Center(
                                          child: FilledButton(
                                            style: FilledButton.styleFrom(
                                              backgroundColor:
                                                  Colors.deepOrangeAccent,
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text('Close'),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                )
                              : SizedBox();
                          setState(() {});
                        },
                        icon: isPressed
                            ? Icon(Icons.favorite, color: Colors.red)
                            : Icon(
                                Icons.favorite_outline_outlined,
                                color: Colors.black,
                              ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.0),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3.0,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.alarm_sharp),
                          Text("${widget.cookTime}", style: TextStyle()),
                        ],
                      ),

                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.yellow),
                          Text("${widget.rating}", style: TextStyle()),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
