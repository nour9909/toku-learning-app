import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {

  String category;
  Function()? onTap;

  CategoryItem({required this.category,this.onTap});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        width: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(
            color: Colors.grey, // border color
            width: 2, // border width
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          category,
          style: TextStyle(fontSize: 24, color: Colors.indigo,fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
