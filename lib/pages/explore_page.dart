import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/user_model.dart';
import '../widgets/fighter_card.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final MapController _mapController = MapController();
  String _selectedBranch = 'Tümü';
  final List<String> _branchFilters = [
    'Tümü',
    'BJJ',
    'Muay Thai',
    'Boxing',
    'MMA'
  ];

  static String get _mapboxToken => dotenv.env['MAPBOX_PUBLIC_TOKEN'] ?? '';

  List<UserModel> get filteredFighters {
    if (_selectedBranch == 'Tümü') return MockData.fighters;
    return MockData.fighters
        .where((f) => f.branch == _selectedBranch)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          // Harita
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(41.0082, 28.9784),
              initialZoom: 12.0,
              backgroundColor: AppColors.primaryDark,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://api.mapbox.com/styles/v1/mapbox/dark-v11/tiles/{z}/{x}/{y}@2x?access_token=$_mapboxToken',
                userAgentPackageName: 'com.matmatch.app',
                maxZoom: 19,
              ),
              MarkerLayer(
                markers: filteredFighters.map((fighter) {
                  return Marker(
                    point: LatLng(fighter.latitude, fighter.longitude),
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () => _showFighterCard(context, fighter),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.neonGreen,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  AppColors.neonGreen.withValues(alpha: 0.6),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.person,
                          color: AppColors.primaryDark,
                          size: 22,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          // Üst filtre barı
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderGreen),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedBranch,
                    dropdownColor: AppColors.cardBg,
                    style: const TextStyle(
                      color: AppColors.neonGreen,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                    icon: const Icon(Icons.arrow_drop_down,
                        color: AppColors.neonGreen),
                    items: _branchFilters
                        .map((b) => DropdownMenuItem(
                              value: b,
                              child: Text('SPOR TÜRLERİ: $b'),
                            ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedBranch = val);
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFighterCard(BuildContext context, UserModel fighter) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => FighterCard(
        fighter: fighter,
        onPropose: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, '/send-proposal', arguments: fighter);
        },
      ),
    );
  }
}
