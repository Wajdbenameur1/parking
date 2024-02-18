import 'package:flutter/material.dart';

class SquareTile extends StatelessWidget {
  final String imagePath;
  const SquareTile({super.key, required this.imagePath});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: const Color.fromRGBO(30, 53, 47, 1),
      ),
      ),
      child: Image.asset(
      imagePath,
      height: 40,),
    );
  }
}
