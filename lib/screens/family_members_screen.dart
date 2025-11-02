import 'package:flutter/material.dart';
import 'package:learningapp/models/family_model.dart';
import '../components/family_card_item.dart';


List<FamilyModel> family = [
  FamilyModel(
    englishMember: "Father",
    japaneseMember: "chichioya",
    image: "assets/images/family_members/family_father.png",
    sound: "sounds/family_members/father.wav"
  ),
  FamilyModel(
    englishMember: "Mother",
    japaneseMember: "hahaoya",
    image: "assets/images/family_members/family_mother.png",
    sound: "sounds/family_members/mother.wav"
  ),
  FamilyModel(
    englishMember: "Daughter",
    japaneseMember: "musume",
    image: "assets/images/family_members/family_daughter.png",
    sound: "sounds/family_members/daughter.wav"
  ),
  FamilyModel(
    englishMember: "Grandfather",
    japaneseMember: "ojiisan",
    image: "assets/images/family_members/family_grandfather.png",
    sound: "sounds/family_members/grand father.wav"
  ),
  FamilyModel(
    englishMember: "Grandmother",
    japaneseMember: "sobo",
    image: "assets/images/family_members/family_grandmother.png",
    sound: "sounds/family_members/grand mother.wav"
  ),
  FamilyModel(
    englishMember: "Older Brother",
    japaneseMember: "nisan",
    image: "assets/images/family_members/family_older_brother.png",
    sound: "sounds/family_members/older bother.wav"
  ),
  FamilyModel(
    englishMember: "Older Sister",
    japaneseMember: "ane",
    image: "assets/images/family_members/family_older_sister.png",
    sound: "sounds/family_members/older sister.wav"
  ),
  FamilyModel(
    englishMember: "Son",
    japaneseMember: "musuko",
    image: "assets/images/family_members/family_son.png",
    sound: "sounds/family_members/son.wav"
  ),
  FamilyModel(
    englishMember: "Younger Brother",
    japaneseMember: "otōto",
    image: "assets/images/family_members/family_younger_brother.png",
    sound: "sounds/family_members/younger brohter.wav"
  ),
  FamilyModel(
    englishMember: "Younger Sister",
    japaneseMember: "imōto",
    image: "assets/images/family_members/family_younger_sister.png",
    sound: "sounds/family_members/younger sister.wav"
  ),
];

class FamilyMembersScreen extends StatelessWidget {
  const FamilyMembersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade50,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Family Members",
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
        backgroundColor: Colors.indigoAccent,
      ),
      body: ListView.builder(
        itemCount: family.length,
        itemBuilder: (context, index) => FamilyCardItem(family: family[index]),
      ),
    );
  }
}
