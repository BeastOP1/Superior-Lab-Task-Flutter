
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: Colors.white,
        primary: false,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [

            SizedBox(
              height: 36,
            ),
            Text(
              "About Us",
              maxLines: 1,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              textAlign: TextAlign.start,
            ),


            MenuItemButton(
              leadingIcon: Icon(Icons.question_answer_outlined, size: 25,),
              child: Text('Q&A',style: TextStyle(
                  fontSize: 18
              ),),
              onPressed: (){

              },
              trailingIcon: Icon(Icons.keyboard_arrow_right_sharp, size: 25,),
            )
          ],
        ),
      );
  }
}
