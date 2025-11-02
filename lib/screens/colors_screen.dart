import 'package:flutter/material.dart';
import '../components/color_card_item.dart';
import '../models/colors_model.dart';

List<ColorsModel> colors = [
  ColorsModel(
    englishColor: "Black",
    japaneseColor: "Kuro",
    image: "assets/images/colors/color_black.png",
    sound: "sounds/colors/black.wav",
  ),
  ColorsModel(
    englishColor: "Brown",
    japaneseColor: "Chairo",
    image: "assets/images/colors/color_brown.png",
    sound: "sounds/colors/brown.wav",
  ),
  ColorsModel(
    englishColor: "Dusty yellow",
    japaneseColor: "Kasareru kiiro ",
    image: "assets/images/colors/color_dusty_yellow.png",
    sound: "sounds/colors/dusty yellow.wav",
  ),
  ColorsModel(
    englishColor: "Gray",
    japaneseColor: "Haiiro",
    image: "assets/images/colors/color_gray.png",
    sound: "sounds/colors/gray.wav",
  ),
  ColorsModel(
    englishColor: "Green",
    japaneseColor: "Midori",
    image: "assets/images/colors/color_green.png",
    sound: "sounds/colors/green.wav",
  ),
  ColorsModel(
    englishColor: "Red",
    japaneseColor: "Aka",
    image: "assets/images/colors/color_red.png",
    sound: "sounds/colors/red.wav",
  ),
  ColorsModel(
    englishColor: "White",
    japaneseColor: "Shiro",
    image: "assets/images/colors/color_white.png",
    sound: "sounds/colors/white.wav",
  ),
  ColorsModel(
    englishColor: "Yellow",
    japaneseColor: "Kiiro",
    image: "assets/images/colors/yellow.png",
    sound: "sounds/colors/yellow.wav",
  ),
];

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Colors",
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
        backgroundColor: Colors.indigoAccent,
      ),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) => ColorCardItem(color: colors[index]),
      ),
    );
  }
}
