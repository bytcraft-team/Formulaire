import 'package:flutter/material.dart';
import 'package:new_app/User.dart';

class ProfilePage extends StatelessWidget {

  final User? user;
  const ProfilePage({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
        backgroundColor: const Color.fromARGB(255, 210, 125, 176,)),
      body: user == null
          ? _buildEmptyProfile()
          : _buildUserProfile(),
    );
  }

  Widget _buildEmptyProfile() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_off , size: 100, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            'Aucun profil disponible', 
             style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 10 ),
          Text(
            'Remplissez le formulaire sur la page d\'accueil', 
            style: TextStyle(color: Colors.grey),
          )
        ],
      ),
    );
  }

  Widget _buildUserProfile() {
   return SingleChildScrollView(
    padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue.shade100,
            child: Icon(Icons.person , size: 60 , color: Colors.blue),
          ),
        ),
        
        SizedBox(height: 24),
         Center(
         child :Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Informations personnelles',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              SizedBox(height: 12),

            Row(
            children: [
              Text("Nom: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.nom}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("Age: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.age}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("Genre: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.genre}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("date de naissance: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.dateNaiss}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("Les competences: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.competence.join(',')}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("Niveau de competences: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.niveauCompetence}"),
            ],
          ),
                SizedBox(height: 12),
            Row(
            children: [
              Text("Ville: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${user?.ville}"),
            ],
          ),
                SizedBox(height: 12),

              ],
            ),
            ),
         )
         )
      ],
    ),
   );
  }
}
