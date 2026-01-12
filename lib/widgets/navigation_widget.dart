import 'package:flutter/material.dart';
import 'package:recipe_app/screens/favourites_screen.dart';
import 'package:recipe_app/screens/home_screen.dart';


class NavigationWidget extends StatefulWidget {
  const NavigationWidget({super.key});

  @override
  State<NavigationWidget> createState() => _NavigationWidgetState();
}

class _NavigationWidgetState extends State<NavigationWidget> {
  int currentIndex=0;


  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      fixedColor: Colors.deepOrange,
      elevation: 10,
      currentIndex: currentIndex,
      
      items: [
        BottomNavigationBarItem(
        label: 'Home',
        icon: IconButton(onPressed: () 
        {
           Navigator.push(context,MaterialPageRoute(builder: (context) {
            return HomeScreen();
          },));
          setState(() {
            currentIndex=0;
          });
        }, icon: Icon(Icons.home),),
        ),

        BottomNavigationBarItem(

        label: 'Favourites',

        icon: IconButton(
          onPressed: () 
        {
          Navigator.push(context,MaterialPageRoute(builder: (context) {
            return FavouritesScreen();
          },));
          setState(() {
            currentIndex=1;
          });
        }, icon: Icon(Icons.favorite),),
        ),

        BottomNavigationBarItem(
        label: 'Profile',
        icon: IconButton(onPressed: () 
        {
          
          setState(() {
            currentIndex=2;
          });
        }, icon: Icon(Icons.person),),
        ),
        
        ],);
  }
}