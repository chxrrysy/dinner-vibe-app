
import 'package:flutter/material.dart';
import '../../data/repositories/restaurant_repository.dart';
import '../../domain/entities/restaurant.dart';
import 'restaurant_detail_screen.dart'; // Import the detail screen

class SearchResultsScreen extends StatefulWidget {
  final Set<String> selectedTags;

  const SearchResultsScreen({super.key, required this.selectedTags});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final RestaurantRepository _restaurantRepository = RestaurantRepository();
  late Future<List<Restaurant>> _searchResultsFuture;

  @override
  void initState() {
    super.initState();
    _searchResultsFuture = _restaurantRepository.searchRestaurants(widget.selectedTags);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Results'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selected Tags:',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: widget.selectedTags.map((tag) => Chip(label: Text(tag))).toList(),
            ),
            const Divider(height: 32.0),
            Expanded(
              child: FutureBuilder<List<Restaurant>>(
                future: _searchResultsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No restaurants found.'));
                  }

                  final restaurants = snapshot.data!;
                  return ListView.builder(
                    itemCount: restaurants.length,
                    itemBuilder: (context, index) {
                      final restaurant = restaurants[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListTile(
                          leading: restaurant.mainMenus.isNotEmpty && restaurant.mainMenus.first.imageUrl != null
                              ? Image.network(
                                  restaurant.mainMenus.first.imageUrl!,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.restaurant, size: 40);
                                  },
                                )
                              : const Icon(Icons.restaurant, size: 40),
                          title: Text(restaurant.name),
                          subtitle: Text(restaurant.mainMenus.map((e) => e.name).join(', ')),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RestaurantDetailScreen(restaurant: restaurant),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
