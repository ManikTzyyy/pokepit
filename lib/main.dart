import 'package:flutter/material.dart';
import 'package:pokepit/views/detail_pokemon_page.dart';
import 'package:pokepit/views/homepage.dart';


void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pokepit",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
