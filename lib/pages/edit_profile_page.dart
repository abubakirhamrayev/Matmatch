import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/neon_button.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _weightController;
  late TextEditingController _cityController;
  late TextEditingController _bioController;
  late String _selectedBranch;
  late String _selectedLevel;

  @override
  void initState() {
    super.initState();
    final user = MockData.currentUser;
    _nameController = TextEditingController(text: user.name);
    _weightController =
        TextEditingController(text: user.weight.toString());
    _cityController = TextEditingController(text: user.city);
    _bioController = TextEditingController(text: user.bio ?? '');
    _selectedBranch = user.branch;
    _selectedLevel = user.level;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _cityController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.neonGreen),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'PROFİLİ DÜZENLE',
          style: TextStyle(
            color: AppColors.neonGreen,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            shadows: [
              Shadow(
                color: AppColors.neonGreen.withValues(alpha: 0.5),
                blurRadius: 10,
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: AppColors.borderGreen, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 48,
                      backgroundColor: AppColors.cardBg,
                      child: Text(
                        _nameController.text.isNotEmpty
                            ? _nameController.text.substring(0, 1)
                            : '?',
                        style: const TextStyle(
                          color: AppColors.neonGreen,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: AppColors.borderGreen),
                      ),
                      child: const Icon(Icons.camera_alt,
                          color: AppColors.textSecondary, size: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'FOTOĞRAFI DEĞİŞTİR',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 28),
            // Ad Soyad
            _buildLabel('AD SOYAD'),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              style: const TextStyle(color: AppColors.textPrimary),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 20),
            // Branş ve Seviye yan yana
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('BRANŞ'),
                      const SizedBox(height: 8),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: AppColors.borderGreen),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedBranch,
                            isExpanded: true,
                            dropdownColor: AppColors.cardBg,
                            style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 14),
                            icon: const Icon(Icons.keyboard_arrow_down,
                                color: AppColors.textMuted, size: 18),
                            items: MockData.branches
                                .map((b) => DropdownMenuItem(
                                      value: b,
                                      child: Text(b),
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
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('SEVİYE'),
                      const SizedBox(height: 8),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: AppColors.borderGreen),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedLevel,
                            isExpanded: true,
                            dropdownColor: AppColors.cardBg,
                            style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 14),
                            icon: const Icon(Icons.keyboard_arrow_down,
                                color: AppColors.textMuted, size: 18),
                            items: MockData.levels
                                .map((l) => DropdownMenuItem(
                                      value: l,
                                      child: Text(l),
                                    ))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedLevel = val);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Ağırlık ve Şehir yan yana
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('AĞIRLIK (KG)'),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _weightController,
                        style: const TextStyle(
                            color: AppColors.textPrimary),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('ŞEHİR'),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _cityController,
                        style: const TextStyle(
                            color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Hakkımda
            _buildLabel('HAKKIMDA'),
            const SizedBox(height: 8),
            TextField(
              controller: _bioController,
              style: const TextStyle(color: AppColors.textPrimary),
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Kendinizi tanıtın...',
              ),
            ),
            const SizedBox(height: 36),
            // Kaydet butonu
            NeonButton(
              text: 'DEĞİŞİKLİKLERİ KAYDET',
              onPressed: () {
                // Mock veri güncelle
                MockData.currentUser = MockData.currentUser;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Profil güncellendi! ✅'),
                    backgroundColor: AppColors.neonGreen,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
    );
  }
}
