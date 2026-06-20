import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/neon_button.dart';

class AddInfoPage extends StatefulWidget {
  const AddInfoPage({super.key});

  @override
  State<AddInfoPage> createState() => _AddInfoPageState();
}

class _AddInfoPageState extends State<AddInfoPage> {
  String? _selectedBranch;
  String _selectedExperience = '0-1 Yıl';
  final _weightController = TextEditingController(text: '00');
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'BİLGİ EKLE',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Branş Seçin
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLabel('BRANŞ SEÇİN'),
                Text(
                  'ZORUNLU',
                  style: TextStyle(
                    color: AppColors.neonGreen.withValues(alpha: 0.7),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.inputBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderGreen),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedBranch,
                  isExpanded: true,
                  hint: const Text(
                    'Branş Seçiniz',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                  dropdownColor: AppColors.cardBg,
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 16),
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: AppColors.neonGreen),
                  items: MockData.branches
                      .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                      .toList(),
                  onChanged: (val) =>
                      setState(() => _selectedBranch = val),
                ),
              ),
            ),
            const SizedBox(height: 28),
            // Deneyim Seviyesi
            _buildLabel('DENEYİM SEVİYESİ'),
            const SizedBox(height: 12),
            Row(
              children: MockData.experienceLevels.map((level) {
                final isSelected = _selectedExperience == level;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedExperience = level),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.neonGreen
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.neonGreen
                              : AppColors.borderGreen,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          level.toUpperCase(),
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.primaryDark
                                : AppColors.textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),
            // Ağırlık
            _buildLabel('AĞIRLIK (KG)'),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightController,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 42,
                      fontWeight: FontWeight.w300,
                    ),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.borderGreen),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'KG',
                  style: TextStyle(
                    color: AppColors.neonGreen,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            // Antrenman Detayları
            _buildLabel('ANTRENMAN DETAYLARI'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ANTRENMANINIZ TARİHİ',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now()
                                .add(const Duration(days: 90)),
                            builder: (c, child) => Theme(
                              data: Theme.of(c).copyWith(
                                colorScheme: const ColorScheme.dark(
                                  primary: AppColors.neonGreen,
                                  surface: AppColors.cardBg,
                                ),
                              ),
                              child: child!,
                            ),
                          );
                          if (date != null) {
                            setState(() => _selectedDate = date);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.inputBg,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: AppColors.borderGreen),
                          ),
                          child: Row(
                            children: [
                              Text(
                                _selectedDate != null
                                    ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                                    : 'mm/dd/yyyy',
                                style: TextStyle(
                                  color: _selectedDate != null
                                      ? AppColors.textPrimary
                                      : AppColors.textMuted,
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_today,
                                  color: AppColors.textMuted, size: 16),
                            ],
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
                      const Text(
                        'ANTRENMANIN SAATİ',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () async {
                          final time = await showTimePicker(
                            context: context,
                            initialTime:
                                const TimeOfDay(hour: 18, minute: 0),
                            builder: (c, child) => Theme(
                              data: Theme.of(c).copyWith(
                                colorScheme: const ColorScheme.dark(
                                  primary: AppColors.neonGreen,
                                  surface: AppColors.cardBg,
                                ),
                              ),
                              child: child!,
                            ),
                          );
                          if (time != null) {
                            setState(() => _selectedTime = time);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.inputBg,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: AppColors.borderGreen),
                          ),
                          child: Row(
                            children: [
                              Text(
                                _selectedTime != null
                                    ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
                                    : '--:-- --',
                                style: TextStyle(
                                  color: _selectedTime != null
                                      ? AppColors.textPrimary
                                      : AppColors.textMuted,
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.access_time,
                                  color: AppColors.textMuted, size: 16),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            // Konum
            _buildLabel('ANTRENMANIN KONUM'),
            const SizedBox(height: 12),
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderGreen),
              ),
              child: Stack(
                children: [
                  // Basit harita placeholder
                  Center(
                    child: Icon(
                      Icons.map,
                      color: AppColors.neonGreen.withValues(alpha: 0.2),
                      size: 60,
                    ),
                  ),
                  // Mevcut konum butonu
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Konum alınıyor...'),
                            backgroundColor: AppColors.neonGreen,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.my_location,
                          color: AppColors.primaryDark, size: 18),
                      label: const Text(
                        'MEVCUT KONUMU KULLAN',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.neonGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            // Haritaya Ekle butonu
            NeonButton(
              text: 'HARİTAYA EKLE',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppColors.cardBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side:
                          const BorderSide(color: AppColors.borderGreen),
                    ),
                    title: const Text(
                      'Eklendi! ✅',
                      style: TextStyle(color: AppColors.neonGreen),
                    ),
                    content: const Text(
                      'Bilgileriniz haritaya başarıyla eklendi.',
                      style:
                          TextStyle(color: AppColors.textSecondary),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Tamam',
                          style: TextStyle(color: AppColors.neonGreen),
                        ),
                      ),
                    ],
                  ),
                );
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
