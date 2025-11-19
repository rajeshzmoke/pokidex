import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class Pokemon {
  final int id;
  final String name;
  final String imgUrl;
  final String error;

  Pokemon({
    required this.id,
    required this.name,
    required this.imgUrl,
    required this.error,
  });

  Pokemon copyWith({
    int? id,
    String? name,
    String? imgUrl,
    String? error,
  }) {
    return Pokemon(
      id: id ?? this.id,
      name: name ?? this.name,
      imgUrl: imgUrl ?? this.imgUrl,
      error: error ?? this.error,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'imgUrl': imgUrl,
      'error': error,
    };
  }

  factory Pokemon.fromMap(Map<String, dynamic> map) {
    return Pokemon(
      id: map['id'] as int,
      name: map['name'] as String,
      imgUrl: map['imgUrl'] as String,
      error: map['error'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Pokemon.fromJson(String source) =>
      Pokemon.fromMap(json.decode(source) as Map<String, dynamic>);
}
