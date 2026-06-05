
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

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
            "Setting",
            maxLines: 1,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            textAlign: TextAlign.start,
          ),

          MenuItemButton(
            leadingIcon: Icon(Icons.font_download_outlined),
            child: Text('Font Setting'),
            onPressed: (){

            },
          ),
          MenuItemButton(
            leadingIcon: Icon(Icons.feedback_outlined),
            child: Text('Feedback'),
            onPressed: (){

            },
          ),

          MenuItemButton(
            leadingIcon: Icon(Icons.contact_support_outlined),
            child: Text('Contact'),
            onPressed: (){

            },
          )
        ],
      ),
    );
  }
}
