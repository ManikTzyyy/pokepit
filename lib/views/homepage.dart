import 'package:flutter/material.dart';
import 'package:pokepit/controllers/get_data.dart';
import 'package:pokepit/utils/style.dart';
import 'package:pokepit/models/pokemon.dart';
import 'package:pokepit/views/detail_pokemon_page.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  HomePage({super.key});

  Future<List<Pokemon>> pokemons = getPokemon();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PokePit", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColor.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        color: AppColor.bg,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            spacing: 5,
            children: [
              Text(
                "Choose your favorite Pokemon to join your team!",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                "Each Pokemon has unique skills, different strengths, and its own speed. Are you ready to become the ultimate trainer?",
                style: TextStyle(
                  color: AppColor.gray,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),

              FutureBuilder(
                future: pokemons,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasData) {
                    final pokemonSnapshot = snapshot.data!;
                    return Expanded(child: buildCardPokemon(pokemonSnapshot));
                  } else {
                    return Center(child: Text("ga ada data ngab"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCardPokemon(List<Pokemon> pokemons) {
    return ListView.builder(
      itemCount: pokemons.length,
      itemBuilder: (BuildContext context, index) {
        final pokemon = pokemons[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DetailPokemon(dataPokemon: pokemon,)),
            );
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: AppColor.purpleWhite,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.network(pokemon.img!),
                Text(
                  pokemon.name!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Column(
                  children: [
                    Text(
                      "Lvl",
                      style: TextStyle(
                        color: AppColor.gray2,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${pokemon.lvl}',
                      style: TextStyle(
                        color: AppColor.gray,
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
