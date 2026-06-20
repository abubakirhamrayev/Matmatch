enum ProposalStatus { pending, accepted, rejected }

class ProposalModel {
  final String id;
  final String senderId;
  final String senderName;
  final String senderBranch;
  final String senderLevel;
  final String? senderAvatar;
  final String receiverId;
  final String receiverName;
  final String branch;
  final String location;
  final DateTime dateTime;
  final String? message;
  ProposalStatus status;
  final DateTime createdAt;

  ProposalModel({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderBranch,
    required this.senderLevel,
    this.senderAvatar,
    required this.receiverId,
    required this.receiverName,
    required this.branch,
    required this.location,
    required this.dateTime,
    this.message,
    this.status = ProposalStatus.pending,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} dk önce';
    if (diff.inHours < 24) return '${diff.inHours} saat önce';
    return '${diff.inDays} gün önce';
  }

  String get formattedDate {
    final now = DateTime.now();
    final diff = dateTime.difference(now);
    if (diff.inDays == 0) {
      return 'Bugün ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
    if (diff.inDays == 1) {
      return 'Yarın ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
    final weekdays = ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar'];
    return '${weekdays[dateTime.weekday - 1]} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
