import 'package:flutter/material.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key,
  this.id,
  this.title,
  this.imageUrl,
  this.cookTime,
  this.servings,
  this.difficulty,
  this.rating,
  this.category,
  this.ingredients,
  this.instructions

  });
  final int? id;
  final String? title;
  final String? imageUrl;
  final int? cookTime;
  final int? servings;
  final String? difficulty;
  final double? rating;
  final String? category;
  final List<String>? ingredients;
  final List<String>? instructions;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Text(
            'My Favourites',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: 5.0,
            ),
            ),
        ),

      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 5,
            crossAxisSpacing: 1,
            childAspectRatio: 0.9
            ), 
            itemCount: 2,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Card(
                    child: Column(
                      children: [
                        Card(
                          color: Colors.orangeAccent,
                          child: Column(
                            children: [
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                child: InkWell(
                                  enableFeedback: true,
                                  splashColor: Colors.deepOrangeAccent[100],
                                  child: Image.asset('assets/images/food_1.png')),
                              ),
                              
                            ],
                          ),
                        ),
                        Text(
                          'Pizza',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 20.0,
                            letterSpacing: 5.0
                          ),
                          ),
                        Divider(),
                        SizedBox(height: 5.0,),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                    Row(
                                      children: [
                                        Icon(Icons.alarm_outlined),
                                        Text(
                                          "45 mins",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w900,
                                          ),
                                          ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.star_border_purple500_rounded,color: Colors.amber,),
                                        Text(
                                          "Rating",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w900,
                                          ),
                                          ),
                                      ],
                                    ),
                                ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            );
      },
      ),
    );
  }
}