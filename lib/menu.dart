import 'package:final_project_coffee/Profile.dart';
import 'package:final_project_coffee/details.dart';
import 'package:final_project_coffee/home.dart';
import 'package:flutter/material.dart';


class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> coffeeTitle = [
      "Espresso",
      "Cappuccino",
      "Mocha",
      "Latte",
      "Macchiato"
    ];
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: (() => Navigator.push(context, MaterialPageRoute(builder: (context){return Home();}))),
            child: Icon(Icons.arrow_back_ios_new)),
        title: Text(
          "MENU",
          style: TextStyle(
            color: Colors.brown,
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
        backgroundColor: Colors.brown[50],
        toolbarHeight: 100,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Icon(
              Icons.search,
              color: Colors.brown,
              size: 30,
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: ""),
        BottomNavigationBarItem(icon: GestureDetector(
            onTap: (() => Navigator.push(context, MaterialPageRoute(builder: (context){return Profile();}))),
            child: Icon(Icons.person_rounded)), label: ""),
      ]),
      body: content(coffeeTitle),
    );
  }

  Widget content(List<String> coffeeTitle) {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text.rich(
            TextSpan(
                text: "It's Great ",
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.brown[900],
                ),
                children: [
                  TextSpan(
                    text: "Day for Coffee.",
                    style: TextStyle(
                      color: Colors.brown,
                      fontSize: 40,
                    ),
                  ),
                ]),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.vertical,
              itemCount: coffeeTitle.length,
              //shrinkWrap: true,
              itemBuilder: ((context, index) {
                return Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: ListTile(
                    leading: Image.asset('assets/coffee_cup.png'),
                    title: Text(
                      coffeeTitle[index],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: GestureDetector(
                      onTap: (() => Navigator.push(context, MaterialPageRoute(builder: (context){return Details();}))),
                      child: Icon(
                        Icons.keyboard_arrow_right,
                        size: 30,
                      ),
                    ),
                  ),
                );
              })),
        )
      ],
    );
  }
}
