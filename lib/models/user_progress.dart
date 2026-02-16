class UserProgress {
  String uid;
  String displayName;
  String photoUrl;
  String email;
  int totalXP;
  int streak;
  int hearts;
  List<int> completedLessons;
  String lastActiveDate;
  String role;
  bool isBanned;
  String nickname;
  bool nicknameSet;
  bool channelsSubscribed;
  bool hasRatedApp;
  Map<String, String> lessonScores; // "lessonId": "score/total"

  UserProgress({
    this.uid = '',
    this.displayName = '',
    this.photoUrl = '',
    this.email = '',
    this.totalXP = 0,
    this.streak = 0,
    this.hearts = 5,
    List<int>? completedLessons,
    String? lastActiveDate,
    this.role = 'user',
    this.isBanned = false,
    this.nickname = '',
    this.nicknameSet = false,
    this.channelsSubscribed = false,
    this.hasRatedApp = false,
    Map<String, String>? lessonScores,
  })  : completedLessons = completedLessons ?? [],
        lastActiveDate = lastActiveDate ?? '',
        lessonScores = lessonScores ?? {};

  int get level {
    if (totalXP >= 2000) return 5;
    if (totalXP >= 1200) return 4;
    if (totalXP >= 600) return 3;
    if (totalXP >= 250) return 2;
    return 1;
  }

  String get levelName {
    switch (level) {
      case 5:
        return 'Usta';
      case 4:
        return 'Ilg\'or';
      case 3:
        return 'O\'rta';
      case 2:
        return 'Boshlang\'ich+';
      default:
        return 'Boshlang\'ich';
    }
  }

  int get nextLevelXP {
    switch (level) {
      case 1:
        return 250;
      case 2:
        return 600;
      case 3:
        return 1200;
      case 4:
        return 2000;
      default:
        return totalXP;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'email': email,
      'totalXP': totalXP,
      'streak': streak,
      'hearts': hearts,
      'completedLessons': completedLessons,
      'lastActiveDate': lastActiveDate,
      'role': role,
      'isBanned': isBanned,
      'nickname': nickname,
      'nicknameSet': nicknameSet,
      'channelsSubscribed': channelsSubscribed,
      'hasRatedApp': hasRatedApp,
      'lessonScores': lessonScores,
    };
  }

  factory UserProgress.fromMap(Map<String, dynamic> map) {
    return UserProgress(
      uid: map['uid'] ?? '',
      displayName: map['displayName'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      email: map['email'] ?? '',
      totalXP: map['totalXP'] ?? 0,
      streak: map['streak'] ?? 0,
      hearts: map['hearts'] ?? 5,
      completedLessons: List<int>.from(map['completedLessons'] ?? []),
      lastActiveDate: map['lastActiveDate'] ?? '',
      role: map['role'] ?? 'user',
      isBanned: map['isBanned'] ?? false,
      nickname: map['nickname'] ?? '',
      nicknameSet: map['nicknameSet'] ?? false,
      channelsSubscribed: map['channelsSubscribed'] ?? false,
      hasRatedApp: map['hasRatedApp'] ?? false,
      lessonScores: Map<String, String>.from(map['lessonScores'] ?? {}),
    );
  }
}
