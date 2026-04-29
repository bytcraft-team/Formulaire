import 'package:flutter/material.dart';
import 'package:new_app/UsersPage.dart';
import 'package:new_app/profil.dart';
import 'package:new_app/User.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulaire',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 242, 158, 217),
        ),
        useMaterial3: true,
      ),

      home: const FormulaireScreen(),
    );
  }
}

class FormulaireScreen extends StatefulWidget {
  const FormulaireScreen({super.key});

  @override
  State<FormulaireScreen> createState() => _FormulaireScreenState();
}

class _FormulaireScreenState extends State<FormulaireScreen> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  String _genre = 'Femme';

  bool _ui = false;
  bool _api = false;
  bool _git = false;
  double _niveauP = 0.0;
  User? _user;
  String? _ville;
  final List<String> _villes = ['Casabalnca', 'Safi', 'Agadir', 'Tanger'];

  void _ajouter() {
    String nom = _nomController.text;
    int? age = int.tryParse(_ageController.text);

    if (nom.isEmpty || _ageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez remplir tout les champs'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_ville == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez selectionner une ville !'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    DateTime? dateNaiss;
    List<String> parts = _dateController.text.split("/");

    if (parts.length == 3) {
      int? day = int.tryParse(parts[0]);
      int? month = int.tryParse(parts[1]);
      int? year = int.tryParse(parts[2]);
      if (day != null && month != null && year != null) {
        dateNaiss = DateTime(year, month, day);
      }
    }
    List<String> compenetces = [];
    if (_ui) compenetces.add('UI/UX Design');
    if (_api) compenetces.add('API Integration');
    if (_git) compenetces.add('Git');

    _user = User(
      nom: nom,
      age: age,
      genre: _genre,
      competence: compenetces,
      dateNaiss: dateNaiss,
      niveauCompetence: _niveauP,
      ville: _ville,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Ajouté : $nom, $age ans , $_genre , $_ville , $_niveauP',
        ),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'Voir profil',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfilePage(user: _user)),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color:Color.fromARGB(255, 209, 140, 165),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Menu de Navigation',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                Text(
                  'Application Flutter',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Acceuil'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profil'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(user: _user),
                ),
              );
            },
          ),

          Divider(),

          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Paramètres'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: Icon(Icons.help),
            title: Text('Aide'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Déconnexion', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.person_2_outlined),
            title: Text("page des utilisateurs"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Userspage()),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulaire"),
        backgroundColor: Color.fromARGB(255, 209, 140, 165),
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.text,
              controller: _nomController,
              decoration: InputDecoration(
                labelText: ' Nom ',
                hintText: 'Entrez votre Nom ...',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              keyboardType: TextInputType.number,
              controller: _ageController,
              decoration: InputDecoration(
                labelText: ' Age ',
                hintText: 'Entrez votre age ...',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              keyboardType: TextInputType.datetime,
              controller: _dateController,
              decoration: InputDecoration(
                hintText: "ex: 24/03/2005",
                labelText: "Date de naissance",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Genre : ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                Radio<String>(
                  value: "Homme",
                  groupValue: _genre,
                  onChanged: (String? value) {
                    setState(() {
                      _genre = value!;
                    });
                  },
                ),
                const Text("Homme"),
                const SizedBox(width: 20),
                Radio<String>(
                  value: 'Femme',
                  groupValue: _genre,
                  //activeColor: Colors.pink,
                  onChanged: (value) {
                    setState(() {
                      _genre = value!;
                    });
                  },
                ),
                const Text('Femme'),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              'Competences ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            CheckboxListTile(
              title: const Text('UI/UX Design'),
              value: _ui,
              onChanged: (bool? value) {
                setState(() {
                  _ui = value!;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('API Integration'),
              value: _api,
              onChanged: (bool? value) {
                setState(() {
                  _api = value!;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('Git'),
              value: _git,
              onChanged: (bool? value) {
                setState(() {
                  _git = value!;
                });
              },
            ),

            const SizedBox(height: 20),
            const Text(
              "Niveau de competence :",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Slider(
              value: _niveauP,
              max: 100,
              divisions: 10,
              label: _niveauP.round().toString(),
              onChanged: (double value) => setState(() => _niveauP = value),
            ),

            const SizedBox(height: 20),

            const Text('ville', style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _ville,
              hint: const Text('Sélectionnez votre pays'),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.flag),
                border: OutlineInputBorder(),
              ),
              items: _villes.map((String villes) {
                return DropdownMenuItem<String>(
                  value: villes,
                  child: Text(villes),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _ville = newValue;
                });
              },
            ),

            const SizedBox(height: 30),

            // Bouton Ajouter
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _ajouter,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 209, 140, 165),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
