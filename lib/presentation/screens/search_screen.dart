import 'package:flutter/material.dart';
import 'search_results_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _selectedTasteTags = {};
  final Set<String> _selectedTextureTags = {};
  final Set<String> _selectedCarbTags = {};

  final List<String> _tasteTags = ['매콤', '달콤', '짭짤', '새콤', '고소', '느끼', '담백'];
  final List<String> _textureTags = ['부드러움', '바삭함', '쫄깃함', '아삭함', '촉촉함'];
  final List<String> _carbTags = ['밥', '면', '빵'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 9.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: Row(
                  children: [
                    Text(
                      '오늘은 어떤게 땡기나요?',
                      style: TextStyle(color: Colors.grey[600], fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              final allSelectedTags = <String>{
                ..._selectedTasteTags,
                ..._selectedTextureTags,
                ..._selectedCarbTags,
              };

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SearchResultsScreen(selectedTags: allSelectedTags),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTagSection('땡기는맛', _tasteTags, _selectedTasteTags),
            _buildTagSection('메인 텍스처', _textureTags, _selectedTextureTags),
            _buildTagSection('탄수화물', _carbTags, _selectedCarbTags),
          ],
        ),
      ),
    );
  }

  Widget _buildTagSection(
    String title,
    List<String> tags,
    Set<String> selectedTags,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: tags.map((tag) {
            final isSelected = selectedTags.contains(tag);
            return ChoiceChip(
              label: Text(tag),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    selectedTags.add(tag);
                  } else {
                    selectedTags.remove(tag);
                  }
                });
              },
              showCheckmark: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
                side: BorderSide(
                  color: isSelected ? Colors.transparent : Colors.black12,
                  width: 2,
                ),
              ),
              selectedColor: Colors.brown[200]!,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16.0),
      ],
    );
  }
}
