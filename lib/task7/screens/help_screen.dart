
import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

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
              "Help?",
              maxLines: 1,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              textAlign: TextAlign.start,
            ),
            Text(
              "How can i Help you?",
              maxLines: 1,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),


            MenuItemButton(
              leadingIcon: Icon(Icons.contact_support_outlined, size: 25,),
              child: Text('Contact Us',style: TextStyle(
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
