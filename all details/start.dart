import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:foodies/screens/cart.dart';
import 'package:foodies/screens/chart.dart';
import 'package:foodies/screens/home.dart';
import 'package:foodies/screens/profile.dart';



class start extends StatefulWidget {
  const start({super.key});

  @override
  State<start> createState() => _startState();
}


class _startState extends State<start> {



int _index=0;

@override
  void initState() {
    _index=0;
    super.initState();
  }


  final List<IconData> icons = [
    Icons.home,
    Icons.shopping_cart,
    Icons.help,
    Icons.person,
  ];

  List screens=[
  home(),
  cart(),
  ChatScreen(),
  profile(),

];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: screens[_index],

      bottomNavigationBar: CurvedNavigationBar(
      
       items: List.generate(icons.length, (index) {
          return Icon(
            icons[index],
            color: _index == index ? Color.fromRGBO(255,120,0,1) : Colors.white,
            size: 32,
          );
        }),
      color: Color.fromRGBO(255,120,0,1),
      animationCurve: Curves.easeInOut,
      animationDuration: Duration(milliseconds: 500),
      buttonBackgroundColor: Colors.white,
      backgroundColor:Colors.transparent,
      height: 75,
      index: _index,
      onTap: (value) {
        

        setState(() {
           _index=value;
          
        });
        },
      ),
      
    

    );
  }
}