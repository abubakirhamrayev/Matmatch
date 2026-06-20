class SessionModel {
  final String id;
  final String title;
  final String type; // Sparring, Open Mat, Technical, Pro Cage
  final String branch; // BJJ, Muay Thai, Boxing, MMA
  final String location;
  final String locationName;
  final double latitude;
  final double longitude;
  final DateTime dateTime;
  final String level; // Tüm Seviyeler, Yeni Başlayan, Orta Seviye, İleri Seviye, Profesyonel
  final String weightRange; // 80-90 kg, Serbest, Hafif Siklet vb.
  final String? coachName;
  final String? coachTitle;
  final String? coachAvatar;
  final String? imageUrl;
  final double distanceKm;
  final int maxParticipants;
  final int currentParticipants;

  SessionModel({
    required this.id,
    required this.title,
    required this.type,
    required this.branch,
    required this.location,
    required this.locationName,
    required this.latitude,
    required this.longitude,
    required this.dateTime,
    required this.level,
    required this.weightRange,
    this.coachName,
    this.coachTitle,
    this.coachAvatar,
    this.imageUrl,
    this.distanceKm = 0,
    this.maxParticipants = 10,
    this.currentParticipants = 0,
  });

  String get formattedDate {
    final now = DateTime.now();
    final diff = dateTime.difference(now);
    if (diff.inDays == 0) return 'Bugün ${_formatTime()}';
    if (diff.inDays == 1) return 'Yarın ${_formatTime()}';
    final weekdays = [
      'Pazartesi',
      'Salı',
      'Çarşamba',
      'Perşembe',
      'Cuma',
      'Cumartesi',
      'Pazar'
    ];
    return '${weekdays[dateTime.weekday - 1]} ${_formatTime()}';
  }

  String _formatTime() {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String get formattedDistance {
    return '${distanceKm.toStringAsFixed(1)} KM UZAKTA';
  }
}
