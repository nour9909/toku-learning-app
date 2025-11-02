import 'package:flutter/material.dart';
import 'package:learningapp/screens/colors_screen.dart';
import 'package:learningapp/screens/family_members_screen.dart';
import 'package:learningapp/screens/numbers_screen.dart';
import 'package:learningapp/screens/phrases_screen.dart';
import '../components/category_item.dart';

class HomeScreen extends StatelessWidget {
  List<String> categoryList = [
    "Numbers",
    "Family Members",
    "Colors",
    "Phrases",
  ];

  List<Widget> categoryScreens = [
    NumbersScreen(),
    FamilyMembersScreen(),
    ColorsScreen(),
    PhrasesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Toku",
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
        backgroundColor: Colors.indigoAccent,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CategoryItem(
                category: categoryList[0],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return categoryScreens[0];
                      },
                    ),
                  );
                },
              ),
              CategoryItem(
                category: categoryList[1],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return categoryScreens[1];
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CategoryItem(
                category: categoryList[2],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return categoryScreens[2];
                      },
                    ),
                  );
                },
              ),
              CategoryItem(
                category: categoryList[3],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return categoryScreens[3];
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      /* GridView.builder(
          padding: EdgeInsets.symmetric(vertical: 40,horizontal: 16),
          itemCount: categoryList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return buildCategoryItem(categoryList[index]);
          },
        )*/
    );
  }
}
