import 'package:flutter/material.dart';
import '../components/number_card_item.dart';
import '../models/numbers_model.dart';

List<NumbersModel> numbers = [
  NumbersModel(
    englishNumbers: "One",
    japaneseNumbers: "ichi",
    image: "assets/images/numbers/number_one.png",
    sound: "sounds/numbers/number_one_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Two",
    japaneseNumbers: "ni",
    image: "assets/images/numbers/number_two.png",
    sound: "sounds/numbers/number_two_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Three",
    japaneseNumbers: "san",
    image: "assets/images/numbers/number_three.png",
    sound: "sounds/numbers/number_three_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Four",
    japaneseNumbers: "shi",
    image: "assets/images/numbers/number_four.png",
    sound: "sounds/numbers/number_four_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Five",
    japaneseNumbers: "go",
    image: "assets/images/numbers/number_five.png",
    sound: "sounds/numbers/number_five_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Six",
    japaneseNumbers: "roku",
    image: "assets/images/numbers/number_six.png",
    sound: "sounds/numbers/number_six_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Seven",
    japaneseNumbers: "shichi",
    image: "assets/images/numbers/number_seven.png",
    sound: "sounds/numbers/number_seven_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Eight",
    japaneseNumbers: "hachi",
    image: "assets/images/numbers/number_eight.png",
    sound: "sounds/numbers/number_eight_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Nine",
    japaneseNumbers: "kyu",
    image: "assets/images/numbers/number_nine.png",
    sound: "sounds/numbers/number_nine_sound.mp3",
  ),
  NumbersModel(
    englishNumbers: "Ten",
    japaneseNumbers: "juu",
    image: "assets/images/numbers/number_ten.png",
    sound: "sounds/numbers/number_ten_sound.mp3",
  ),
];

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Numbers",
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
        backgroundColor: Colors.indigoAccent,
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) => NumberCardItem(number: numbers[index]),
      ),
    );
  }
}
