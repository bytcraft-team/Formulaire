import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/UserModel.dart';
import '../data/Databasehelper.dart'; 

class Apiservice {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  
  // Instance Singleton pour la gestion de la base de données locale
  static final _dbHelper = Databasehelper.instance;

  /// Récupère tous les utilisateurs (Cache SQLite d'abord, puis API)
  static Future<List<UserModel>> getAllUsers() async {
    try {
      // 1. On vérifie d'abord si les données existent en local (SQLite)
      final List<UserModel> localUsers = await _dbHelper.getUsers();

      // Si le cache contient des données, on les retourne immédiatement (Mode Hors-ligne)
      if (localUsers.isNotEmpty) {
        print("→ Données chargées depuis SQLite");
        return localUsers;
      }

      // 2. Si SQLite est vide, on fait l'appel vers l'API distante
      print("→ Connexion à l'API en cours...");
      final url = Uri.parse('$baseUrl/users');
      
      final response = await http.get(
        url,
        // AJOUT DES HEADERS : Indispensable pour éviter l'erreur 403 sur certains appareils
        headers: {
          'Content-Type': 'application/json',
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        
        // Conversion du JSON en liste d'objets UserModel
        List<UserModel> users = data.map((userJson) => UserModel.fromJson(userJson)).toList();

        // 3. Sauvegarde dans SQLite pour les prochaines utilisations (mise en cache)
        await _dbHelper.insertUsers(users);
        print("→ API succès : Données mises en cache dans SQLite");

        return users;
      } else {
        // En cas d'erreur serveur (ex: 403, 404, 500)
        throw Exception('Erreur serveur: ${response.statusCode}');
      }
    } catch (e) {
      // 4. En cas d'erreur réseau totale (pas d'internet), on vérifie une dernière fois le cache
      final backupUsers = await _dbHelper.getUsers();
      if (backupUsers.isNotEmpty) {
        print("→ Mode secours : Affichage du cache après erreur réseau");
        return backupUsers;
      }
      
      // Si même le cache est vide, on renvoie l'erreur finale
      throw Exception('Échec du chargement : $e');
    }
  }

  /// Récupère un seul utilisateur par son ID
  static Future<UserModel> getUserById(int id) async {
    final url = Uri.parse("$baseUrl/users/$id");
    
    final response = await http.get(
      url,
      headers: {'User-Agent': 'Mozilla/5.0'},
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Utilisateur non trouvé');
    }
  }
}