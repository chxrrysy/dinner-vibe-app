
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/restaurant.dart';

class RestaurantRepository {
  final FirebaseFirestore _firestore;

  RestaurantRepository({FirebaseFirestore? firestore}) 
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<List<Restaurant>> searchRestaurants(Set<String> tags) async {
    if (tags.isEmpty) {
      return [];
    }

    try {
      // For simplicity, this example queries only based on 'taste' tags.
      // Firestore limitations require more complex solutions for multi-array queries.
      Query<Map<String, dynamic>> query = _firestore.collection('restaurants')
          .where('tags.taste', arrayContainsAny: tags.toList());

      final querySnapshot = await query.get();

      final restaurants = querySnapshot.docs
          .map((doc) => Restaurant.fromFirestore(doc))
          .toList();

      return restaurants;
    } catch (e) {
      // It's a good practice to log the error.
      print('Error searching restaurants: $e');
      // Depending on the app's needs, you might want to rethrow the exception
      // or return an empty list.
      return [];
    }
  }
}
