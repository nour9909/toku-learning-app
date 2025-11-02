import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../models/phrases_model.dart';

class PhraseCardItem extends StatelessWidget {
  PhrasesModel phrase;

  PhraseCardItem({required this.phrase});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      padding: EdgeInsets.symmetric(vertical: 16,horizontal: 8),
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: Border.all(
          color: Colors.grey, // border color
          width: 2, // border width
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phrase.japanesePhrase,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  phrase.englishPhrase,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(phrase.sound));
            },
            icon: Icon(Icons.play_arrow),
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
