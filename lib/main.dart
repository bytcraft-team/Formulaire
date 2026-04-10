import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title : 'Formulaire',
      theme : ThemeData(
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
  String _genre = 'Femme';

  bool _doam = false;
  bool _dwfs = false;
  bool _cs = false;
  double _niveauP = 0.0;

  String? _ville;
  final List<String> _villes = ['Casabalnca', 'Safi', 'Agadir', 'Tanger'];

  void _ajouter() {
    String nom = _nomController.text;
    int? age = int.tryParse(_ageController.text);

    if (nom.isEmpty || _ageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content : Text('Veuillez remplir tout les champs'),
          backgroundColor : Colors.red,
        ),
      );
      return;
    }

    if(_ville == null){
        ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content : Text('Veuillez selectionner une ville !'),
          backgroundColor : Colors.orange,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content : Text('Ajouté : $nom, $age ans , $_genre , $_ville , $_niveauP'),
        backgroundColor : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : AppBar(
        title : Text("Formulaire"),
        backgroundColor : const Color.fromARGB(255, 210, 125, 176),
      ),
      body : SingleChildScrollView(
        padding : EdgeInsets.all(16.0),
        child : Column(
          children : [
            TextField(
              keyboardType : TextInputType.text,
              controller : _nomController,
              decoration : InputDecoration(
                labelText : ' Nom ',
                hintText : 'Entrez votre Nom ...',
                prefixIcon : Icon(Icons.person),
                border : OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              keyboardType : TextInputType.number,
              controller : _ageController,
              decoration : InputDecoration(
                labelText : ' Age ',
                hintText : 'Entrez votre age ...',
                prefixIcon : Icon(Icons.cake),
                border : OutlineInputBorder(),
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
              'Filiere ',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            CheckboxListTile(
              title: const Text('DOAM'),
              value: _doam,
              onChanged: (bool? value) {
                setState(() {
                  _doam = value!;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('DWFS'),
              value: _dwfs,
              onChanged: (bool? value) {
                setState(() {
                  _dwfs = value!;
                });
              },
            ),

            CheckboxListTile(
              title: const Text('Cs'),
              value: _cs,
              onChanged: (bool? value) {
                setState(() {
                  _cs = value!;
                });
              },
            ),

            const SizedBox(height: 20),
            const Text(
              "Niveau en programmation :",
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
              items: _villes.map((String _villes) {
                return DropdownMenuItem<String>(
                  value : _villes,
                  child : Text(_villes),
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
              width : double.infinity,
              height : 50,
              child : ElevatedButton.icon(
                onPressed : _ajouter,
                icon : const Icon(Icons.add),
                label : const Text('Ajouter', style: TextStyle(fontSize: 18)),
                style : ElevatedButton.styleFrom(
                  backgroundColor : const Color.fromARGB(255, 216, 128, 163),
                  foregroundColor : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
