import 'dart:convert';

import 'package:hero_app_harge/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository {
  Future<SuperheroResponse?> fechSuperhero(String name) async {
    final response = await http.get(
      Uri.parse(
        "https://superheroapi.com/api/4257575874f04f8b696278ad9f82e0af/search/$name",
      ),
    );
    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(
        decodedJson,
      );
      return superheroResponse;
    } else {
      return null;
    }
  }
}
