import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';

class SearchScreen extends StatefulWidget {
  final String? initialCategory;
  const SearchScreen({super.key, this.initialCategory});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String? _selectedCategory;

  final _mockResults = [
    {'name': 'Dr. Priya Sharma', 'category': 'Dermatologist', 'rating': 4.8, 'price': 500, 'icon': '🩺', 'color': 0xFF3B82F6, 'distance': '1.2 km'},
    {'name': 'Luxe Salon & Spa', 'category': 'Premium Salon', 'rating': 4.9, 'price': 399, 'icon': '💇', 'color': 0xFFEC4899, 'distance': '0.8 km'},
    {'name': 'Dr. Rahul Mehta', 'category': 'General Physician', 'rating': 4.7, 'price': 400, 'icon': '🩺', 'color': 0xFF3B82F6, 'distance': '2.1 km'},
    {'name': 'Glow Studio', 'category': 'Beauty Salon', 'rating': 4.6, 'price': 299, 'icon': '💇', 'color': 0xFFEC4899, 'distance': '1.5 km'},
    {'name': 'InkCraft Studio', 'category': 'Tattoo Artist', 'rating': 4.7, 'price': 1500, 'icon': '🎨', 'color': 0xFF8B5CF6, 'distance': '2.5 km'},
    {'name': 'HealthFirst Labs', 'category': 'Diagnostic Center', 'rating': 4.6, 'price': 299, 'icon': '🔬', 'color': 0xFF06B6D4, 'distance': '1.8 km'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text('Search', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
      ),
      body: Column(
        children: [
          // Search input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: TextField(
              controller: _searchController, autofocus: true,
              style: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimaryDark),
              decoration: InputDecoration(
                hintText: 'Search services, providers...', prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textTertiaryDark),
                filled: true, fillColor: AppColors.darkCard,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
          ).animate().fadeIn(duration: 300.ms),

          // Category filter chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _FilterChip(label: 'All', isSelected: _selectedCategory == null, onTap: () => setState(() => _selectedCategory = null)),
                ...AppConstants.serviceCategories.map((c) => _FilterChip(
                  label: '${c['icon']} ${c['name']}', isSelected: _selectedCategory == c['id'],
                  onTap: () => setState(() => _selectedCategory = c['id'] as String),
                )),
              ],
            ),
          ).animate().fadeIn(duration: 300.ms, delay: 100.ms),

          const SizedBox(height: 8),

          // Results
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _mockResults.length,
              itemBuilder: (context, index) {
                final p = _mockResults[index];
                final color = Color(p['color'] as int);
                return GestureDetector(
                  onTap: () => context.push('/provider/mock_$index'),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard, borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.darkBorder, width: 0.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52, height: 52,
                          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                          child: Center(child: Text(p['icon'] as String, style: const TextStyle(fontSize: 24))),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p['name'] as String, style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                              const SizedBox(height: 2),
                              Text(p['category'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                              const SizedBox(height: 4),
                              Row(children: [
                                const Icon(Icons.star_rounded, color: AppColors.accent, size: 14),
                                const SizedBox(width: 3),
                                Text('${p['rating']}', style: AppTypography.labelSmall.copyWith(color: AppColors.textPrimaryDark)),
                                const SizedBox(width: 10),
                                Icon(Icons.location_on_outlined, color: AppColors.textTertiaryDark, size: 13),
                                Text(p['distance'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark)),
                              ]),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('₹${p['price']}', style: AppTypography.labelLarge.copyWith(color: AppColors.primary)),
                            const SizedBox(height: 4),
                            Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textTertiaryDark),
                          ],
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 100 * index)).slideX(begin: 0.05, end: 0);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySurface : AppColors.darkCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? AppColors.primary.withOpacity(0.3) : AppColors.darkBorder, width: 0.5),
        ),
        child: Text(label, style: AppTypography.labelSmall.copyWith(color: isSelected ? AppColors.primary : AppColors.textSecondaryDark)),
      ),
    );
  }
}
