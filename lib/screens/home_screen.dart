// ignore_for_file: deprecated_member_use, unused_import, prefer_final_fields

import 'package:flutter/material.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:recipe_app/services/recipe_services.dart';
import 'package:recipe_app/widgets/errors_widget.dart';
import 'package:recipe_app/widgets/loading_widget.dart';
import 'package:recipe_app/widgets/navigation_widget.dart';
import 'package:recipe_app/widgets/recipes_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController _searchController=TextEditingController();


  @override
  void initState() {
    super.initState();
    _loadRecipes();
  }

  Future<void>_loadRecipes()async{
    setState(() {
      isLoading=true;
      hasError=false;
    });
    try {
      final fetchedRecipes=await RecipeServices().getRecipes();
      setState(() {
        allRecipes=fetchedRecipes;
        isLoading=false;
      });
    }catch (e){
      setState(() {
        isLoading=false;
        hasError=true;
        errorMessage=e.toString();

      });
    }
  }

  bool isLoading=false;
  bool hasError = false;
  bool isSelectedAll=false;
  bool isSelectedBreakfast=false;
  bool isSelectedLunch=false;
  bool isSelectedDinner=false;
  bool isSelectedDessert=false;
  String errorMessage="";
  
  //!for category filters
  String selectedCategory="all";
  

  List<Recipe> allRecipes=[];

  List<Recipe>recipes=[Recipe(
    id: 1, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_1.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 2, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_2.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 3, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_3.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 4, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_4.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 5, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_5.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 6, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_6.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 7, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_7.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),Recipe(
    id: 8, 
    title: "Creamy pasta", 
    imageUrl: "assets/images/food_8.png", 
    cookTime: 25, 
    servings: 4, 
    difficulty: "medium", 
    rating: 4.5, 
    category: "Desert",
    ingredients:['Tomatoes','Onions','Carrots','spaghetti'] , 
    instructions: ['boil water for 5 mins','put the spaghetti in the boiled water','cut the tomatoes and onions','fry the pasta']
    ),
  ];
  

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0,),
          child: Text(
            'Recipe App',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24.0,
              letterSpacing: 4.0,
            ),
            ),
        ),
        
        bottom: PreferredSize(
          preferredSize: Size(300, 120), 
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SearchBar(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      
                    });
                  },
                  leading: Icon(Icons.search),
                  hintText: 'Search Recipes...',
                ),
                SizedBox(height: 10.0,),
                
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: isSelectedAll ? Colors.white.withOpacity(0.4) :Colors.white,
                            foregroundColor:isSelectedAll ? Colors.white :Colors.deepOrange,
                            side: BorderSide(style: BorderStyle.none)
                          ),
                          onPressed: (){
                            selectedCategory="all";
                            setState(() {
                              isSelectedAll=!isSelectedAll;
                              isSelectedBreakfast=false;
                              isSelectedLunch=false;
                              isSelectedDinner=false;
                              isSelectedDessert=false;

                            });
                          }, 
                          child: Text("All"),
                          ),
                          SizedBox(width: 5.0,),

                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isSelectedBreakfast ?Colors.white : Colors.white.withOpacity(0.4),
                              foregroundColor:isSelectedBreakfast ? Colors.deepOrange : Colors.white,
                              side: BorderSide(color: Colors.white)
                            ),
                          onPressed: (){ 
                            selectedCategory="breakfast"; 
                            setState(() {
                              isSelectedAll=true;
                              isSelectedBreakfast=!isSelectedBreakfast;
                              isSelectedLunch=false;
                              isSelectedDinner=false;
                              isSelectedDessert=false;
                            });
                          }, 
                          child: Text("Breakfast"),
                          ),
                    
                          SizedBox(width: 5.0,),
                    
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isSelectedLunch ?Colors.white : Colors.white.withOpacity(0.4),
                              foregroundColor:isSelectedLunch ? Colors.deepOrange : Colors.white,
                              side: BorderSide(color: Colors.white)
                            ),
                          onPressed: (){
                            selectedCategory="lunch";
                            setState(() {
                              isSelectedAll=true;
                              isSelectedBreakfast=false;
                              isSelectedLunch=!isSelectedLunch;
                              isSelectedDinner=false;
                              isSelectedDessert=false;
                            });
                          }, 
                          child: Text("Lunch"),
                          ),
                    
                          SizedBox(width: 5.0,),
                    
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isSelectedDinner ?Colors.white : Colors.white.withOpacity(0.4),
                              foregroundColor:isSelectedDinner ? Colors.deepOrange : Colors.white,
                              side: BorderSide(color: Colors.white)
                            ),
                          onPressed: (){
                            selectedCategory="dinner";
                            setState(() {
                              isSelectedAll=true;
                              isSelectedBreakfast=false;
                              isSelectedLunch=false;
                              isSelectedDinner=!isSelectedDinner;
                              isSelectedDessert=false;
                              
                            });
                          }, 
                          child: Text("Dinner"),
                          ),
                    
                          SizedBox(width: 5.0,),
                    
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isSelectedDessert ?Colors.white : Colors.white.withOpacity(0.4),
                              foregroundColor:isSelectedDessert ? Colors.deepOrange : Colors.white,
                              side: BorderSide(color: Colors.white)
                            ),
                          onPressed: (){
                            selectedCategory="dessert";
                            setState(() {
                              isSelectedAll=true;
                              isSelectedBreakfast=false;
                              isSelectedLunch=false;
                              isSelectedDinner=false;
                              isSelectedDessert=!isSelectedDessert;
                              
                            });
                          }, 
                          child: Text("Dessert"),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),),
        titleSpacing: 3.0,
      ),
      body: isLoading
      ? LoadingWidget()
      :
      LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount;
          double childAspectRatio;
          if(constraints.maxWidth<400){
            crossAxisCount=1;
            childAspectRatio=0.8;
          }else if(constraints.maxWidth>400 && constraints.maxWidth<600){
            crossAxisCount=2;
            childAspectRatio=0.7;
          }else if(constraints.maxWidth>600 && constraints.maxWidth<900){
            crossAxisCount=3;
            childAspectRatio=0.7;
          }else if(constraints.maxWidth>900 && constraints.maxWidth<1400){
            crossAxisCount=4;
            childAspectRatio=0.6;
          }else{
            crossAxisCount=5;
            childAspectRatio=0.5;
          }
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 8.0,
            childAspectRatio: childAspectRatio
            ), 
            itemCount: recipes.length,
          itemBuilder: (context, index) {
            return Center(
              child: RecipesCard(
                title: recipes[index].title, 
                imageUrl: recipes[index].imageUrl, 
                cookTime: recipes[index].cookTime, 
                servings: recipes[index].servings, 
                difficulty: recipes[index].difficulty, 
                rating: recipes[index].rating, 
                category: recipes[index].category, 
                ingredients: recipes[index].ingredients, 
                instructions: recipes[index].instructions
                ),
            );
          },
          );
          },
      ),

      bottomNavigationBar:NavigationWidget(),

    );
  }
}