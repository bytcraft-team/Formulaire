import 'package:flutter/material.dart';
import 'package:new_app/UserDetailPage.dart';
import 'package:new_app/services/ApiService.dart';
import 'models/UserModel.dart';

class Userspage extends StatefulWidget {
  const Userspage({Key? key}) : super(key: key);

  @override
  _UsersPageState createState() => _UsersPageState();
}

class _UsersPageState extends State<Userspage> {
  late Future<List<UserModel>> usersFuture;

  @override
  void initState() {
    super.initState();

    usersFuture = Apiservice.getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Utilisateurs"),
        backgroundColor: Color.fromARGB(255, 209, 140, 165),
        ),
        
      body: FutureBuilder<List<UserModel>>(
        
        future: usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, color: Colors.red, size: 60),
                  SizedBox(height: 16),
                  Text(
                    "Error : ${snapshot.error}",
                    style: TextStyle(color: Colors.red),
                  ),

                  SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        usersFuture = Apiservice.getAllUsers();
                      });
                    },

                    child: Text('Reessayer'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucun utilisateur trouver'));
          } else {
            final users = snapshot.data!;

            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 228, 174, 194),                   
                      child: Text(user.name.characters.first),
                    ),
                    title: Text(
                      user.name , 
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ), ),
                    subtitle: Text(user.email),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserDetailPage(user: user),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
