/// 👤 User Model
class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final bool isEmailVerified;
  final bool isPremium;
  final int journalStreak;
  final int totalJournals;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    this.isEmailVerified = false,
    this.isPremium = false,
    this.journalStreak = 0,
    this.totalJournals = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        phone: json['phone'] as String?,
        avatarUrl: json['avatar_url'] as String?,
        isEmailVerified: json['is_email_verified'] as bool? ?? false,
        isPremium: json['is_premium'] as bool? ?? false,
        journalStreak: json['journal_streak'] as int? ?? 0,
        totalJournals: json['total_journals'] as int? ?? 0,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] != null
            ? DateTime.parse(json['updated_at'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'avatar_url': avatarUrl,
        'is_email_verified': isEmailVerified,
        'is_premium': isPremium,
        'journal_streak': journalStreak,
        'total_journals': totalJournals,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    bool? isEmailVerified,
    bool? isPremium,
    int? journalStreak,
    int? totalJournals,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      UserModel(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        isPremium: isPremium ?? this.isPremium,
        journalStreak: journalStreak ?? this.journalStreak,
        totalJournals: totalJournals ?? this.totalJournals,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  // Dummy/Test user
  static UserModel get dummy => UserModel(
        id: 'user_001',
        name: 'Alex Johnson',
        email: 'alex.johnson@email.com',
        phone: '9876543210',
        isEmailVerified: true,
        isPremium: true,
        journalStreak: 7,
        totalJournals: 42,
        createdAt: DateTime(2024, 1, 15),
      );
}
