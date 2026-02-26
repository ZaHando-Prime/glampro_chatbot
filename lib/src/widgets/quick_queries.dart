import 'package:flutter/material.dart';

class QuickQueries extends StatelessWidget {
  final Function(String) onQuerySelected;
  final Color primaryColor;
  final Color accentColor;

  const QuickQueries({
    Key? key,
    required this.onQuerySelected,
    required this.primaryColor,
    required this.accentColor,
  }) : super(key: key);

  final List<Map<String, dynamic>> queries = const [
    {'icon': Icons.water_drop, 'text': 'Dry skin routine'},
    {'icon': Icons.face, 'text': 'Acne treatment'},
    {'icon': Icons.brush, 'text': 'Haircare tips'},
    {'icon': Icons.spa, 'text': 'Anti-aging'},
    {'icon': Icons.sunny, 'text': 'Sunscreen SPF'},
    {'icon': Icons.cleaning_services, 'text': 'Face cleanser'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: queries.length,
        itemBuilder: (context, index) {
          final query = queries[index];
          return GestureDetector(
            onTap: () => onQuerySelected(query['text']),
            child: Container(
              width: 85,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, accentColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      query['icon'],
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    query['text'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2D3436),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}