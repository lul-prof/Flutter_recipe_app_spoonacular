// ignore_for_file: deprecated_member_use, unnecessary_to_list_in_spreads, unused_local_variable

import 'package:flutter/material.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key, 
  required this.title,
  required this.imageUrl,
  required this.cookTime,
  required this.servings,
  required this.difficulty,
  required this.rating,
  required this.category,
  required this.ingredients,    
  required this.instructions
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
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  bool isChecked=false;
  bool isPressed=false;
  final List<dynamic>liked=[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          double screenSize= constraints.maxWidth;
          String scrollDirection;
          if(screenSize<400){
            scrollDirection="horizontal";
          }else{
            scrollDirection="vertical";
          }
          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: 1,
            itemBuilder: (context, index) {
              return SingleChildScrollView(
                child: Card(
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(widget.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 5.0,
                          fontSize: 22.0
                        ),
                        ),
                        SizedBox(width: 10.0,),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isPressed=!isPressed;
                            });
                                
                        }, 
                        icon: isPressed ? Icon(Icons.favorite, color: Colors.red,) : Icon(Icons.favorite_border) 
                        ),
                        ],
                        ),
                      ),
                      Divider(),
                      SizedBox(height: 10.0,),
                      Stack(
                        children: [
                          Image.network(widget.imageUrl,
                          fit: BoxFit.scaleDown,
                          errorBuilder: (context, error, stackTrace) {
                            return Stack(
                              children: [
                                Image.asset('assets/images/food_8.png',
                                fit: BoxFit.scaleDown,
                                ),
                              ],

                            );
                          },
                          ),
                        ],
                      ),
                        
                      SizedBox(height: 10.0,),
                      
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star,
                            color: Colors.amber,
                            ),
                            Icon(Icons.star,color: Colors.amber),
                            Icon(Icons.star,color: Colors.amber),
                            Icon(Icons.star_border_outlined),
                            SizedBox(width: 5.0,),
                            Text("${widget.rating}",
                            style: TextStyle(
                              color: Colors.amber,
                              fontWeight: FontWeight.w800,
                              fontSize: 18.0
                            ),
                            ),
                          ],
                        ),
                      ),
                
                      SizedBox(height: 10.0,),
                        
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal:15.0 ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Card(
                                color: Colors.grey.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.alarm),
                                      SizedBox(
                                        width: 4.0,
                                      ),
                                      Text("${widget.cookTime} min")
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.0,),
                          
                              Card(
                                color: Colors.grey.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.people),
                                      SizedBox(
                                        width: 4.0,
                                      ),
                                      Text("${widget.servings} servings"),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.0,),
                          
                              Card(
                                color: Colors.grey.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.poll),
                                      SizedBox(
                                        width: 4.0,
                                      ),
                                      Text(widget.difficulty),
                                    ],
                                  ),
                                ),
                              ),
                              
                              SizedBox(width: 10.0,)
                            ],
                          ),
                        ),
                      ),
                        
                      Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Text("Ingredients",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 20.0
                              ),
                              ),
                            ],
                          ),
                        ),
                        Divider(),
                        ...widget.ingredients.asMap().entries.map((entry){
                          String ingredient=entry.value;
                          return Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: SingleChildScrollView(
                              child: Card(
                                color: Colors.grey[200],
                                clipBehavior: Clip.hardEdge,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SafeArea(
                                    child: Row(
                                      children: [
                                        Checkbox(
                                          value: isChecked, 
                                          onChanged: (value) {
                                            isChecked=!isChecked;
                                            setState(() {
                                              
                                            });
                                          },
                                          ),
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(ingredient,

                                          ),
                                          ),
                                        
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                        
                        
                        FittedBox(
                          child: Row(
                            children: [
                              Text("Instructions",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 20.0
                              ),
                              ),
                            ],
                          ),
                        ),
                        Divider(),
                        ...widget.instructions.asMap().entries.map((entry){
                          int index=entry.key;
                          String instruction=entry.value;
                          return Padding(
                            padding: const EdgeInsets.all(4.0),
                            
                              child: Card(
                                color: Colors.grey[200],
                                child: Padding(
                                  padding: const EdgeInsets.all(14.0),
                                  
                                    child: Row(
                                      children: [
                                        Text('${index +1}. '),
                                         Text(instruction),
                                      ],
                                    ),
                                  
                            
                              ),
                            ),
                          );
                        }).toList()
                        ],),
                      ),
                        
                    ],
                  ),
                ),
              );
        
            },
            );
        },),
      )
    );
  }
}