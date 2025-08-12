import 'package:flutter/material.dart';
import 'package:pokepit/models/pokemon.dart';
import 'package:pokepit/utils/style.dart';

class DetailPokemon extends StatelessWidget {
  const DetailPokemon({super.key, required this.dataPokemon});

  final Pokemon dataPokemon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    dataPokemon.img!,
                  ),
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dataPokemon.name!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: Size.xl,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Lvl',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColor.gray,
                            ),
                          ),
                          TextSpan(
                            text:  '${dataPokemon.lvl!}',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Text(
                  'Skills',
                  style: TextStyle(
                    color: AppColor.gray,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${dataPokemon.skills!.join(', ').toString()}",
                  style: TextStyle(
                    color: AppColor.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildStatsPower('Hp', dataPokemon.power!['hp']),
                    buildStatsPower('Attack', dataPokemon.power!['attack']),
                    buildStatsPower('Speed', dataPokemon.power!['speed']),
                  ],
                ),
              ],
            ),
          ),
          footer(),
        ],
      ),
    );
  }

  Widget footer() {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: AppColor.purpleWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(100),
          topRight: Radius.circular(100),
        ),
      ),
    );
  }

  Widget buildStatsPower(name, data) {
    return Column(
      children: [
        Text(
          name,
          style: TextStyle(
            color: AppColor.gray,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '$data',
          style: TextStyle(
            color: AppColor.black,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
