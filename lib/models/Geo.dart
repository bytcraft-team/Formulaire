class Geo {
  final String lat;
  final String lng;

  Geo({required this.lat, required this.lng});

  factory Geo.fromJson(Map<String, dynamic> json) {
    return Geo(lat: json['lat'], lng: json['lng']);
  }

  //objet ---> SqLite :

  Map<String, dynamic> toMap() {
    return {
      'lat': lat, 
      'lng': lng
      };
  }

  //sqLite ---> objet :
  factory Geo.fromMap(Map<String, dynamic> map) {
    return Geo(
      lat: map['lat'], 
      lng: map['lng']
      );
  }
}
