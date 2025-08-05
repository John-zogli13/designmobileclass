import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final List<String> platforms = ['Behance', 'Pinterest', 'Dribbble', 'InVision'];
  final List<String> selectedPlatforms = [];
  
  final List<String> tags = [
    'Web Design',
    'Art Direction',
    'UI/UX',
    'Branding',
    'Photography',
    'Illustration',
    'Typography',
    'Motion Graphics',
    'Mobile App',
    'Logo Design'
  ];
  final List<String> selectedTags = [];
  
  final List<Color> colors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
    Colors.pink,
    Colors.grey,
    Colors.black,
  ];
  Color? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                selectedPlatforms.clear();
                selectedTags.clear();
                selectedColor = null;
              });
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Platforms Section
            _buildSectionTitle('Platforms'),
            const SizedBox(height: 12),
            ...platforms.map((platform) => _buildPlatformTile(platform)),
            
            const SizedBox(height: 32),
            
            // Tags Section
            _buildSectionTitle('Categories'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags.map((tag) => _buildTagChip(tag)).toList(),
            ),
            
            const SizedBox(height: 32),
            
            // Colors Section
            _buildSectionTitle('Colors'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: colors.map((color) => _buildColorChip(color)).toList(),
            ),
            
            const SizedBox(height: 48),
            
            // Inspire Me Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _showResultsDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'Inspire Me',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildPlatformTile(String platform) {
    final isSelected = selectedPlatforms.contains(platform);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? Colors.purple : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        title: Text(
          platform,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.purple : Colors.black87,
          ),
        ),
        trailing: Icon(
          isSelected ? Icons.check_circle : Icons.circle_outlined,
          color: isSelected ? Colors.purple : Colors.grey,
        ),
        onTap: () {
          setState(() {
            if (isSelected) {
              selectedPlatforms.remove(platform);
            } else {
              selectedPlatforms.add(platform);
            }
          });
        },
      ),
    );
  }

  Widget _buildTagChip(String tag) {
    final isSelected = selectedTags.contains(tag);
    
    return FilterChip(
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
      selectedColor: Colors.purple.withOpacity(0.2),
      labelStyle: TextStyle(
        color: isSelected ? Colors.purple : Colors.grey[700],
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildColorChip(Color color) {
    final isSelected = selectedColor == color;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = isSelected ? null : color;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.purple : Colors.grey.shade300,
            width: isSelected ? 3 : 1,
          ),
        ),
        child: isSelected
            ? const Icon(
                Icons.check,
                color: Colors.white,
                size: 20,
              )
            : null,
      ),
    );
  }

  void _showResultsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Applied Filters'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selectedPlatforms.isNotEmpty) ...[
                const Text('Platforms:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(selectedPlatforms.join(', ')),
                const SizedBox(height: 8),
              ],
              if (selectedTags.isNotEmpty) ...[
                const Text('Tags:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(selectedTags.join(', ')),
                const SizedBox(height: 8),
              ],
              if (selectedColor != null) ...[
                const Text('Color:', style: TextStyle(fontWeight: FontWeight.bold)),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: selectedColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
              if (selectedPlatforms.isEmpty && selectedTags.isEmpty && selectedColor == null)
                const Text('No filters selected'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}