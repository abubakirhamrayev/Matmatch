import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/session_model.dart';
import '../widgets/session_card.dart';

class AllSessionsPage extends StatefulWidget {
  const AllSessionsPage({super.key});

  @override
  State<AllSessionsPage> createState() => _AllSessionsPageState();
}

class _AllSessionsPageState extends State<AllSessionsPage> {
  String _selectedFilter = 'Hepsi';
  final List<String> _filters = [
    'Hepsi',
    'BJJ',
    'Boxing',
    'Muay Thai',
    'MMA'
  ];

  List<SessionModel> get filteredSessions {
    if (_selectedFilter == 'Hepsi') return MockData.sessions;
    return MockData.sessions
        .where((s) => s.branch == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'TÜM SEANSLAR',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filtre çipleri
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: isSelected,
                    label: Text(
                      filter.toUpperCase(),
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.primaryDark
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    selectedColor: AppColors.neonGreen,
                    backgroundColor: AppColors.cardBg,
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.neonGreen
                          : AppColors.borderGreen,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    onSelected: (selected) {
                      setState(() => _selectedFilter = filter);
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Seans listesi
          Expanded(
            child: ListView.builder(
              itemCount: filteredSessions.length,
              itemBuilder: (context, index) {
                final session = filteredSessions[index];
                return SessionCard(
                  session: session,
                  onTap: () {
                    Navigator.pushNamed(context, '/session-detail',
                        arguments: session);
                  },
                  onJoin: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('${session.title} seansına katıldınız!'),
                        backgroundColor: AppColors.neonGreen,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
