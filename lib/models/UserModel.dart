import 'dart:convert';

import 'Address.dart';
import 'Company.dart';

class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final Address address;
  final String phone;
  final String website;
  final Company company;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.company,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      address: Address.fromJson(json['address']),
      phone: json['phone'],
      website: json['website'],
      company: Company.fromJson(json['company']),
    );
  }

  //obejet ---> sqLite :

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'address': jsonEncode(address.toMap()),
      'phone': phone,
      'website': website,
      'company': jsonEncode(company.toMap()),
    };
  }

  //sqlite ---> objet :

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      username: map['username'],
      email: map['email'],
      address: Address.fromMap(jsonDecode(map['address'] as String)),
      phone: map['phone'],
      website: map['website'],
      company: Company.fromMap(jsonDecode(map['company'])),
    );
  }
}
