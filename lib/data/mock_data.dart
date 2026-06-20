import '../models/user_model.dart';
import '../models/session_model.dart';
import '../models/proposal_model.dart';

class MockData {
  // ─── Mevcut Kullanıcı ───
  static UserModel currentUser = UserModel(
    id: 'u1',
    name: 'Abu-bakır Hamrayev',
    email: 'ebubekir@gmail.com',
    branch: 'Judo',
    level: 'İleri seviye',
    weight: 78,
    city: 'İstanbul',
    latitude: 41.0082,
    longitude: 28.9784,
    avatarUrl: '',
    bio:
        '10 yıldır Judo ile ilgileniyorum. Haftada 4 gün antrenman yapıyorum. Sparring partneri arıyorum.',
    experienceYears: 5,
    trustScore: 4.8,
    branches: [
      BranchInfo(name: 'Judo', icon: '🥊', level: 'Yüksek Seviye', years: 10),
      BranchInfo(name: 'BJJ', icon: '🥋', level: 'Yeni Başlayan', years: 1),
    ],
    trainingHistory: [
      TrainingHistory(
        title: 'Müsabaka Hazırlık Dersi',
        description: 'İleri Seviye Sparring ve Guard Geçişleri',
        date: 'Bugün',
        duration: '2 saat',
      ),
      TrainingHistory(
        title: 'Açık Minder Antrenmanı',
        description: 'Bacak kilitleri ve defans odaklı',
        date: 'Dün',
        duration: '1.5 saat',
      ),
    ],
  );

  // ─── Sporcular ───
  static List<UserModel> fighters = [
    UserModel(
      id: 'u2',
      name: 'Muhammet Mete Akkamış',
      email: 'mete@gmail.com',
      branch: 'MMA',
      level: 'İleri Seviye',
      weight: 82,
      city: 'İstanbul',
      latitude: 41.0422,
      longitude: 29.0083,
      avatarUrl: '',
      experienceYears: 4,
      trustScore: 4.6,
      branches: [
        BranchInfo(name: 'MMA', icon: '🥋', level: 'Orta seviye', years: 3),
        BranchInfo(
            name: 'Grappling', icon: '🤼', level: 'Orta Seviye', years: 3),
      ],
    ),
    UserModel(
      id: 'u3',
      name: 'Mehmet Bayraktar',
      nickname: 'WinD',
      email: 'wind666@mail.com',
      branch: 'Kickboxing',
      level: 'Profesyonel',
      weight: 92,
      city: 'İstanbul',
      latitude: 41.0186,
      longitude: 28.9802,
      avatarUrl: '',
      experienceYears: 8,
      trustScore: 4.9,
      branches: [
        BranchInfo(
            name: 'Kickboxing', icon: '🦶', level: 'Profesyonel', years: 8),
      ],
    ),
  ];

  // ─── Antrenman Seansları ───
  static List<SessionModel> sessions = [
    SessionModel(
      id: 's1',
      title: 'Muay Thai Sparring',
      type: 'Sparring',
      branch: 'Muay Thai',
      location: 'Kadıköy',
      locationName: 'Kadıköy Combat Club',
      latitude: 40.9903,
      longitude: 29.0295,
      dateTime: DateTime.now().add(const Duration(hours: 3)),
      level: 'Orta Seviye',
      weightRange: '80-90 kg',
      coachName: 'Caner Aksu',
      coachTitle: 'HEAD COACH',
      distanceKm: 2.0,
    ),
    SessionModel(
      id: 's2',
      title: 'BJJ No-Gi Rolling',
      type: 'Open Mat',
      branch: 'BJJ',
      location: 'Beşiktaş',
      locationName: 'Beşiktaş BJJ Academy',
      latitude: 41.0430,
      longitude: 29.0010,
      dateTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
      level: 'Tüm Seviyeler',
      weightRange: '70-80 kg',
      distanceKm: 4.5,
    ),
    SessionModel(
      id: 's3',
      title: 'BJJ Open Mat',
      type: 'Open Mat',
      branch: 'BJJ',
      location: 'Şişli',
      locationName: 'Gracie Barra Academy',
      latitude: 41.0602,
      longitude: 28.9877,
      dateTime: DateTime.now().add(const Duration(hours: 4)),
      level: 'İleri Seviye',
      weightRange: '80kg - 90kg',
      distanceKm: 2.0,
    ),
    SessionModel(
      id: 's4',
      title: 'Boxing Technical',
      type: 'Technical',
      branch: 'Boxing',
      location: 'Üsküdar',
      locationName: 'Elite Boxing Hub',
      latitude: 41.0232,
      longitude: 29.0151,
      dateTime: DateTime.now().add(const Duration(hours: 5)),
      level: 'Yeni Başlayan',
      weightRange: 'Serbest',
      distanceKm: 1.2,
    ),
    SessionModel(
      id: 's5',
      title: 'MMA Pro Cage',
      type: 'Pro Cage',
      branch: 'MMA',
      location: 'Bakırköy',
      locationName: 'Dojo X MMA Center',
      latitude: 40.9804,
      longitude: 28.8723,
      dateTime: DateTime.now().add(const Duration(days: 3)),
      level: 'Profesyonel',
      weightRange: '77kg',
      distanceKm: 6.0,
    ),
    SessionModel(
      id: 's6',
      title: 'Muay Thai Sparring',
      type: 'Sparring',
      branch: 'Muay Thai',
      location: 'Kadıköy',
      locationName: 'Iron Fist Gym',
      latitude: 40.9950,
      longitude: 29.0300,
      dateTime: DateTime.now().add(const Duration(days: 1, hours: 4)),
      level: 'Orta Seviye',
      weightRange: 'Hafif Siklet',
      distanceKm: 4.5,
    ),
  ];

  // ─── Teklifler ───
  static List<ProposalModel> proposals = [
    ProposalModel(
      id: 'p1',
      senderId: 'u2',
      senderName: 'Kerem M.',
      senderBranch: 'BJJ',
      senderLevel: 'Blue Belt',
      receiverId: 'u1',
      receiverName: 'Mert Demir',
      branch: 'BJJ',
      location: 'Grange MMA',
      dateTime: DateTime.now().add(const Duration(days: 1, hours: 4)),
      message: 'Guard geçişleri çalışmak isterim.',
    ),
    ProposalModel(
      id: 'p2',
      senderId: 'u3',
      senderName: 'Selin V.',
      senderBranch: 'Kickboxing',
      senderLevel: 'Pro',
      receiverId: 'u1',
      receiverName: 'Mert Demir',
      branch: 'Kickboxing',
      location: 'Kadıköy Fight Club',
      dateTime: DateTime.now().add(const Duration(days: 2, hours: 6)),
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    ProposalModel(
      id: 'p3',
      senderId: 'u6',
      senderName: 'Ahmet K.',
      senderBranch: 'Boxing',
      senderLevel: 'Orta Seviye',
      receiverId: 'u1',
      receiverName: 'Mert Demir',
      branch: 'Boxing',
      location: 'Taksim Boxing Arena',
      dateTime: DateTime.now().add(const Duration(days: 3)),
      message: 'Teknik antrenman yapalım.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ProposalModel(
      id: 'p4',
      senderId: 'u4',
      senderName: 'Alex Rivera',
      senderBranch: 'MMA',
      senderLevel: 'Seçkin',
      receiverId: 'u1',
      receiverName: 'Mert Demir',
      branch: 'MMA',
      location: 'Dojo X MMA Center',
      dateTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  // ─── Branş Listesi ───
  static const List<String> branches = [
    'BJJ',
    'Muay Thai',
    'Boxing',
    'MMA',
    'Güreş',
    'Kickboxing',
    'Judo',
    'Karate',
  ];

  // ─── Seviye Listesi ───
  static const List<String> levels = [
    'Yeni Başlayan',
    'Orta Seviye',
    'İleri Seviye',
    'Profesyonel',
  ];

  // ─── Deneyim Seviyeleri ───
  static const List<String> experienceLevels = [
    '0-1 Yıl',
    '1-3 Yıl',
    '3-5 Yıl',
    '5+ Yıl',
  ];
}
