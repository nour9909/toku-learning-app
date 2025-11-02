import 'package:flutter/material.dart';
import 'package:learningapp/components/phrase_card_item.dart';
import '../components/number_card_item.dart';
import '../models/numbers_model.dart';
import '../models/phrases_model.dart';

List<PhrasesModel> phrases = [
  PhrasesModel(
    englishPhrase: "Are you coming?",
    japanesePhrase: "Anata wa kimasu ka?",
    sound: "sounds/phrases/are_you_coming.wav"
  ),
  PhrasesModel(
    englishPhrase: "Do not forget to subscribe",
    japanesePhrase: "Wasurezu ni tōroku shite kudasai",
    sound: "sounds/phrases/dont_forget_to_subscribe.wav"
  ),
  PhrasesModel(
    englishPhrase: "How are you feeling?",
    japanesePhrase: "Kibun wa dō desu ka?",
    sound: "sounds/phrases/how_are_you_feeling.wav"
  ),
  PhrasesModel(
    englishPhrase: "I love anime.",
    japanesePhrase: "Watashi wa anime ga daisuki desu.",
    sound: "sounds/phrases/i_love_anime.wav"
  ),
  PhrasesModel(
    englishPhrase: "I love programming.",
    japanesePhrase: "Watashi wa puroguramingu ga daisuki desu.",
    sound: "sounds/phrases/i_love_programming.wav"
  ),
  PhrasesModel(
    englishPhrase: "Programming is easy.",
    japanesePhrase: "Puroguramingu wa kantan desu.",
    sound: "sounds/phrases/programming_is_easy.wav"
  ),
  PhrasesModel(
    englishPhrase: "What is your name?",
    japanesePhrase: "Anata no namae wa nan desu ka?",
    sound: "sounds/phrases/what_is_your_name.wav"
  ),
  PhrasesModel(
    englishPhrase: "Where are you going?",
    japanesePhrase: "Doko e ikimasu ka?",
    sound: "sounds/phrases/where_are_you_going.wav"
  ),
  PhrasesModel(
    englishPhrase: "Yes, I am coming.",
    japanesePhrase: "Hai, ikimasu.",
    sound: "sounds/phrases/yes_im_coming.wav"
  ),
];

class PhrasesScreen extends StatelessWidget {
  const PhrasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Phrases",
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
        backgroundColor: Colors.indigoAccent,
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) => PhraseCardItem(phrase: phrases[index]),
      ),
    );
  }
}
