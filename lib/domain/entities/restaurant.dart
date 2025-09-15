
import 'package:cloud_firestore/cloud_firestore.dart';

class Restaurant {
  final String id; // Document ID
  final String name;
  final String regionId;
  final List<Menu> mainMenus;
  final List<Menu> sideMenus;
  final Tags tags;
  final String? notes;
  final Corkage? corkage;
  final DateTime createdAt;
  final DateTime updatedAt;

  Restaurant({
    required this.id,
    required this.name,
    required this.regionId,
    required this.mainMenus,
    required this.sideMenus,
    required this.tags,
    this.notes,
    this.corkage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Restaurant.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Restaurant(
      id: doc.id,
      name: data['name'] as String,
      regionId: data['regionId'] as String,
      mainMenus: (data['mainMenus'] as List<dynamic>)
          .map((menu) => Menu.fromMap(menu as Map<String, dynamic>))
          .toList(),
      sideMenus: (data['sideMenus'] as List<dynamic>)
          .map((menu) => Menu.fromMap(menu as Map<String, dynamic>))
          .toList(),
      tags: Tags.fromMap(data['tags'] as Map<String, dynamic>),
      notes: data['notes'] as String?,
      corkage: data['corkage'] != null
          ? Corkage.fromMap(data['corkage'] as Map<String, dynamic>)
          : null,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'regionId': regionId,
      'mainMenus': mainMenus.map((menu) => menu.toMap()).toList(),
      'sideMenus': sideMenus.map((menu) => menu.toMap()).toList(),
      'tags': tags.toMap(),
      'notes': notes,
      'corkage': corkage?.toMap(),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}

class Menu {
  final String name;
  final String description;
  final String? imageUrl;

  Menu({
    required this.name,
    required this.description,
    this.imageUrl,
  });

  factory Menu.fromMap(Map<String, dynamic> map) {
    return Menu(
      name: map['name'] as String,
      description: map['description'] as String,
      imageUrl: map['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}

class Tags {
  final List<String> taste;
  final List<String> texture;
  final List<String> carb;

  Tags({
    required this.taste,
    required this.texture,
    required this.carb,
  });

  factory Tags.fromMap(Map<String, dynamic> map) {
    return Tags(
      taste: List<String>.from(map['taste'] as List? ?? []),
      texture: List<String>.from(map['texture'] as List? ?? []),
      carb: List<String>.from(map['carb'] as List? ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'taste': taste,
      'texture': texture,
      'carb': carb,
    };
  }
}

class Corkage {
  final bool allowed;
  final String? memo;

  Corkage({
    required this.allowed,
    this.memo,
  });

  factory Corkage.fromMap(Map<String, dynamic> map) {
    return Corkage(
      allowed: map['allowed'] as bool,
      memo: map['memo'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'allowed': allowed,
      'memo': memo,
    };
  }
}
