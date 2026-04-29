import 'dart:convert';

import 'Geo.dart';

class Address {
  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final Geo geo;

  Address({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'],
      suite: json['suite'],
      city: json['city'],
      zipcode: json['zipcode'],
      geo: Geo.fromJson(json['geo']),
    );
  }

  //objet ---> SqLite :
  Map<String, dynamic> toMap() {
    return {
      'street': street,
      'suite': suite,
      'city': city,
      'zipcode': zipcode,
      'geo': jsonEncode(geo.toMap()),
    };
  }

  //sqlite ---> objet :
  factory Address.fromMap(Map<String, dynamic> objet) {
    return Address(
      street: objet['street'],
      suite: objet['suite'],
      city: objet['city'],
      zipcode: objet['zipcode'],
      geo: Geo.fromMap(jsonDecode(objet['geo'])),
    );
  }
}
