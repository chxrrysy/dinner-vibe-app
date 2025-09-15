
import 'package:flutter/material.dart';
import '../../domain/entities/restaurant.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'Main Menus'),
            ...restaurant.mainMenus.map((menu) => _buildMenuCard(menu)),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Side Menus'),
            ...restaurant.sideMenus.map((menu) => _buildMenuCard(menu)),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Tags'),
            _buildTagsWrap(restaurant.tags),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Notes'),
            Text(restaurant.notes ?? 'No additional notes.'),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Corkage Info'),
            _buildCorkageInfo(restaurant.corkage),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildMenuCard(Menu menu) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: menu.imageUrl != null
            ? Image.network(
                menu.imageUrl!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 40),
              )
            : const Icon(Icons.fastfood, size: 40),
        title: Text(menu.name),
        subtitle: Text(menu.description),
      ),
    );
  }

  Widget _buildTagsWrap(Tags tags) {
    final allTags = [...tags.taste, ...tags.texture, ...tags.carb];
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: allTags.map((tag) => Chip(label: Text(tag))).toList(),
    );
  }

  Widget _buildCorkageInfo(Corkage? corkage) {
    if (corkage == null) {
      return const Text('Corkage information not available.');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Allowed: ${corkage.allowed ? 'Yes' : 'No'}'),
        if (corkage.memo != null) Text('Memo: ${corkage.memo}'),
      ],
    );
  }
}
