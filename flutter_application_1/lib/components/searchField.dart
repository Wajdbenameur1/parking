// ignore_for_file: file_names

import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  

  const SearchField({
    Key? key,
    required this.hintText,
    required this.obscureText,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.01),
      child: Stack(
        children: [
          TextFormField(
            obscureText: obscureText,
            decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color.fromRGBO(51, 81, 65, 1),
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color.fromRGBO(51, 81, 65, 1),
                ),
              ),
              fillColor: const Color.fromRGBO(51, 81, 65, 1),
              filled: true,
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey[500]),
            ),
        
          ),
          Positioned(
            right: MediaQuery.of(context).size.width * 0.02,
            top: MediaQuery.of(context).size.height * 0.02,
            child: Icon(
              Icons.search,
              size: MediaQuery.of(context).size.width * 0.08,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
