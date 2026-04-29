import 'dart:convert';

import 'package:new_app/models/UserModel.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<UserModel> getUserById(int id) async {
    final url = Uri.parse("$baseUrl/users/$id");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        return UserModel.fromJson(data);
      } else {
        throw Exception(
          'Échec du chargement de l\'utilisateur: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception("Erreur réseau: $e");
    }
  }

  //récupérer tous les utilisateurs :

  static Future<List<UserModel>> getAllUsers() async {

    
    final url = Uri.parse('$baseUrl/users');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> users = jsonDecode(response.body);

        return users.map((user) => UserModel.fromJson(user)).toList();

      }else{
          throw Exception(
          'Échec du chargement de l\'utilisateur: ${response.statusCode}',
        );
      }
    } catch (e) {
          throw Exception('Erreur réseau: $e'); 
    }
  }
}
