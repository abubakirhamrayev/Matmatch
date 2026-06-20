class UserModel {
  final String id;
  final String name;
  final String? nickname;
  final String email;
  final String branch; // BJJ, Muay Thai, Boxing, MMA, Güreş
  final String level; // Yeni Başlayan, Orta Seviye, İleri Seviye, Profesyonel
  final String? beltRank; // Ku şak bilgisi (BJJ için)
  final int weight; // kg
  final String city;
  final double latitude;
  final double longitude;
  final String avatarUrl;
  final String? bio;
  final int experienceYears;
  final double trustScore;
  final bool isActive;
  final List<BranchInfo> branches;
  final List<TrainingHistory> trainingHistory;

  UserModel({
    required this.id,
    required this.name,
    this.nickname,
    required this.email,
    required this.branch,
    required this.level,
    this.beltRank,
    required this.weight,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.avatarUrl,
    this.bio,
    required this.experienceYears,
    this.trustScore = 4.5,
    this.isActive = true,
    this.branches = const [],
    this.trainingHistory = const [],
  });
}

class BranchInfo {
  final String name;
  final String icon;
  final String level;
  final int years;

  BranchInfo({
    required this.name,
    required this.icon,
    required this.level,
    required this.years,
  });
}

class TrainingHistory {
  final String title;
  final String description;
  final String date;
  final String duration;

  TrainingHistory({
    required this.title,
    required this.description,
    required this.date,
    required this.duration,
  });
}
