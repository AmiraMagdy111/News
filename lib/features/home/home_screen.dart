
import 'package:evently/core/theming/styles_manager.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Home"),
      ),
      body: Column(
        children: [
          Text("Good Morning\nHere is Some News For You",style: StylesManager.googleFont24LightMedium,),
        ],
      ),
    );
  }
}
