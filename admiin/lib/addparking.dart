import 'package:flutter/material.dart';

class AddParking extends StatefulWidget {
  const AddParking({Key? key}) : super(key: key);

  @override
  State<AddParking> createState() => _AddParkingState();
}

class _AddParkingState extends State<AddParking> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20,),
            Row(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage('lib/images/bar.png'),
                            )
                            ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
