/// 📔 Journal Model
class JournalModel {
  final String id;
  final String userId;
  final String title;
  final String content;
  final String mood;
  final String? aiInsight;
  final String? imageUrl;
  final List<String> tags;
  final int wordCount;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const JournalModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.mood,
    this.aiInsight,
    this.imageUrl,
    this.tags = const [],
    this.wordCount = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory JournalModel.fromJson(Map<String, dynamic> json) => JournalModel(
        id: json['id'] as String,
        userId: json['user_id'] as String,
        title: json['title'] as String,
        content: json['content'] as String,
        mood: json['mood'] as String,
        aiInsight: json['ai_insight'] as String?,
        imageUrl: json['image_url'] as String?,
        tags: List<String>.from(json['tags'] as List? ?? []),
        wordCount: json['word_count'] as int? ?? 0,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] != null
            ? DateTime.parse(json['updated_at'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'title': title,
        'content': content,
        'mood': mood,
        'ai_insight': aiInsight,
        'image_url': imageUrl,
        'tags': tags,
        'word_count': wordCount,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  JournalModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? content,
    String? mood,
    String? aiInsight,
    String? imageUrl,
    List<String>? tags,
    int? wordCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      JournalModel(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        title: title ?? this.title,
        content: content ?? this.content,
        mood: mood ?? this.mood,
        aiInsight: aiInsight ?? this.aiInsight,
        imageUrl: imageUrl ?? this.imageUrl,
        tags: tags ?? this.tags,
        wordCount: wordCount ?? this.wordCount,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  // Dummy entries for testing
  static List<JournalModel> get dummyList => [
        JournalModel(
          id: 'j001',
          userId: 'user_001',
          title: 'Morning Reflection',
          content: 'Today I woke up feeling incredibly energized and ready to take on the world...',
          mood: 'Happy',
          aiInsight: 'Your writing reflects a very positive emotional state today!',
          wordCount: 120,
          tags: ['morning', 'gratitude'],
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        JournalModel(
          id: 'j002',
          userId: 'user_001',
          title: 'Midday Thoughts',
          content: 'The meeting went well, but I am feeling a bit overwhelmed with deadlines...',
          mood: 'Anxious',
          aiInsight: 'There are signs of work-related stress. Try taking short breaks.',
          wordCount: 98,
          tags: ['work', 'stress'],
          createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        ),
        JournalModel(
          id: 'j003',
          userId: 'user_001',
          title: 'Evening Walk',
          content: 'Took a long walk by the lake and felt completely at peace with everything...',
          mood: 'Calm',
          aiInsight: 'Nature seems to have a very positive effect on your mood!',
          wordCount: 145,
          tags: ['nature', 'peace', 'walk'],
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
}
