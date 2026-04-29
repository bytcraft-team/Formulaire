class Company {
  final String name;
  final String catchPhrase;
  final String bs;
  Company({required this.name, required this.catchPhrase, required this.bs});

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      name: json['name'],
      catchPhrase: json['catchPhrase'],
      bs: json['bs'],
    );
  }

  //objet ---> SqLite :
  Map<String, dynamic> toMap() {
    return {'name': name, 'catchPhrase': catchPhrase, 'bs': bs};
  }


  //Sqlite ---> objet :
  factory Company.fromMap(Map<String, dynamic> map) {
    return Company(
      name: map['name'], 
      catchPhrase: map['catchPhrase'], 
      bs: map['bs']
      );
  }
}
