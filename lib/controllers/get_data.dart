import 'package:http/http.dart' as http;
import 'package:pokepit/models/pokemon.dart';
import 'dart:convert';

Future<List<Pokemon>> getPokemon() async {
  var url = Uri.parse("https://www.barizaloka.id/api/pokemon");
  final response = await http.get(url);
  final List body = json.decode(response.body);

  return body.map((e) => Pokemon.fromJson(e)).toList();
}
