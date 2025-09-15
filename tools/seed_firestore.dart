
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../lib/firebase_options.dart'; // Adjust the import path as needed

// Sample data to seed
final List<Map<String, dynamic>> sampleRestaurants = [
  {
    'name': 'Pizza Palace',
    'mainMenus': [
      {'name': 'Margherita', 'description': 'Classic cheese and tomato', 'imageUrl': 'https://picsum.photos/200/300?random=1'},
      {'name': 'Pepperoni', 'description': 'Spicy pepperoni slices', 'imageUrl': 'https://picsum.photos/200/300?random=2'},
    ],
    'sideMenus': [
      {'name': 'Garlic Bread', 'description': 'Toasted with garlic butter'},
    ],
    'tags': {
      'taste': ['savory', 'cheesy'],
      'texture': ['crispy', 'chewy'],
      'carb': ['flour'],
    },
    'corkage': {'allowed': true, 'memo': 'Wine only'},
    'notes': 'Family-friendly atmosphere.',
  },
  {
    'name': 'Sushi Central',
    'mainMenus': [
      {'name': 'California Roll', 'description': 'Crab, avocado, cucumber', 'imageUrl': 'https://picsum.photos/200/300?random=3'},
      {'name': 'Tuna Nigiri', 'description': 'Fresh tuna slice on rice', 'imageUrl': 'https://picsum.photos/200/300?random=4'},
    ],
    'sideMenus': [
      {'name': 'Miso Soup', 'description': 'Traditional Japanese soup'},
    ],
    'tags': {
      'taste': ['umami', 'fresh'],
      'texture': ['soft', 'sticky'],
      'carb': ['rice'],
    },
    'corkage': {'allowed': false},
    'notes': 'Best for fresh seafood lovers.',
  },
  // Add more restaurants here
];

Future<void> main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final collection = firestore.collection('restaurants');

  print('Seeding data to Firestore...');

  for (final restaurantData in sampleRestaurants) {
    // Using the restaurant name as a document ID for simplicity.
    // In a real app, you would use a unique ID.
    final docId = restaurantData['name'].replaceAll(' ', '_').toLowerCase();
    await collection.doc(docId).set(restaurantData);
    print('  - Added ${restaurantData['name']}');
  }

  print('Seeding complete!');
}
