import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../data/models/user.dart';
import '../data/models/progress.dart';
import '../data/levels_data.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class GameState extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  AppUser? _currentUser;
  List<LevelProgress> _progressList = [];
  int _comboCount = 0;
  int _sessionXp = 0;
  List<String> _earnedBadgeIds = [];

  AppUser? get currentUser => _currentUser;
  List<LevelProgress> get progressList => _progressList;
  int get comboCount => _comboCount;
  int get sessionXp => _sessionXp;
  List<String> get earnedBadgeIds => _earnedBadgeIds;
  int get totalLevels => allLevels.length;

  // ─── Auth ───
  Future<bool> register(String username, String displayName, String pin) async {
    final existing = await _db.getUserByUsername(username);
    if (existing != null) return false;
    final id = await _db.insertUser(AppUser(
      username: username,
      displayName: displayName,
      createdAt: DateTime.now().toIso8601String(),
    ));
    await _secureStorage.write(key: 'pin_$username', value: pin);
    _currentUser = await _db.getUserById(id);
    await _loadProgress();
    notifyListeners();
    return true;
  }

  Future<bool> login(String username, String pin) async {
    final user = await _db.getUserByUsername(username);
    if (user == null) return false;
    final storedPin = await _secureStorage.read(key: 'pin_$username');
    if (storedPin != pin) return false;
    _currentUser = user;
    await _loadProgress();
    await _updateStreak();
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _progressList = [];
    _comboCount = 0;
    _sessionXp = 0;
    notifyListeners();
  }

  // ─── Progress ───
  Future<void> _loadProgress() async {
    if (_currentUser == null) return;
    _progressList = await _db.getAllProgress(_currentUser!.id!);
    final badges = await _db.getBadges(_currentUser!.id!);
    _earnedBadgeIds = badges
        .where((b) => b['earned'] == 1)
        .map((b) => b['badge_id'] as String)
        .toList();
  }

  bool isLevelUnlocked(int levelId) {
    if (levelId == 1) return true;
    final requiredXp = allLevels[levelId - 1].requiredXp;
    return (_currentUser?.totalXp ?? 0) >= requiredXp;
  }

  LevelProgress? getProgressForLevel(int levelId) {
    try {
      return _progressList.firstWhere((p) => p.levelId == levelId);
    } catch (_) {
      return null;
    }
  }

  int getStarsForLevel(int levelId) {
    return getProgressForLevel(levelId)?.stars ?? 0;
  }

  // ─── Game Play ───
  Future<void> completeQuestion(bool correct, int xpBase) async {
    if (_currentUser == null) return;
    if (correct) {
      _comboCount++;
      final multiplier = _comboCount >= 5 ? 3 : (_comboCount >= 3 ? 2 : 1);
      final xpEarned = xpBase * multiplier;
      _sessionXp += xpEarned;
      _currentUser = _currentUser!.copyWith(
        totalXp: _currentUser!.totalXp + xpEarned,
      );
    } else {
      _comboCount = 0;
    }
    await _db.updateUser(_currentUser!);
    notifyListeners();
  }

  Future<void> completeLevel(int levelId, int correctCount, int totalCount) async {
    if (_currentUser == null) return;
    final accuracy = totalCount > 0 ? correctCount / totalCount : 0.0;
    final stars = accuracy >= 0.9 ? 3 : (accuracy >= 0.7 ? 2 : (accuracy >= 0.5 ? 1 : 0));
    final existing = getProgressForLevel(levelId);
    final progress = LevelProgress(
      userId: _currentUser!.id!,
      levelId: levelId,
      stars: (existing != null && existing.stars > stars) ? existing.stars : stars,
      bestScore: _sessionXp > (existing?.bestScore ?? 0) ? _sessionXp : (existing?.bestScore ?? 0),
      attempts: (existing?.attempts ?? 0) + 1,
      completed: true,
      accuracy: accuracy,
      lastAttemptDate: DateTime.now().toIso8601String(),
    );
    await _db.upsertProgress(progress);
    await _checkBadges(levelId, accuracy, stars);
    _comboCount = 0;
    _sessionXp = 0;
    await _loadProgress();
    notifyListeners();
  }

  void resetSession() {
    _comboCount = 0;
    _sessionXp = 0;
    notifyListeners();
  }

  // ─── Streak ───
  Future<void> _updateStreak() async {
    if (_currentUser == null) return;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final lastPlayed = _currentUser!.lastPlayedDate;
    if (lastPlayed == today) return;
    final yesterday = DateTime.now().subtract(const Duration(days: 1)).toIso8601String().substring(0, 10);
    int newStreak;
    if (lastPlayed == yesterday) {
      newStreak = _currentUser!.currentStreak + 1;
    } else {
      newStreak = 1;
    }
    _currentUser = _currentUser!.copyWith(
      currentStreak: newStreak,
      longestStreak: newStreak > _currentUser!.longestStreak ? newStreak : _currentUser!.longestStreak,
      lastPlayedDate: today,
    );
    await _db.updateUser(_currentUser!);
    notifyListeners();
  }

  // ─── Badges ───
  Future<void> _checkBadges(int levelId, double accuracy, int stars) async {
    if (_currentUser == null) return;
    final userId = _currentUser!.id!;
    // First level completed
    if (levelId == 1 && !_earnedBadgeIds.contains('first_blood')) {
      await _awardBadge(userId, 'first_blood', 'First Blood', 'Complete your first level', '🗡️');
    }
    // Perfect score
    if (stars == 3 && !_earnedBadgeIds.contains('perfectionist')) {
      await _awardBadge(userId, 'perfectionist', 'Perfectionist', 'Get 3 stars on any level', '⭐');
    }
    // Math wizard (complete levels 1-4)
    final mathLevels = [1, 2, 3, 4];
    if (mathLevels.contains(levelId)) {
      final allDone = mathLevels.every((l) => getProgressForLevel(l)?.completed == true || l == levelId);
      if (allDone && !_earnedBadgeIds.contains('math_wizard')) {
        await _awardBadge(userId, 'math_wizard', 'Math Wizard', 'Complete all math levels', '🧙');
      }
    }
    // Neural Architect (complete level 7)
    if (levelId == 7 && !_earnedBadgeIds.contains('neural_architect')) {
      await _awardBadge(userId, 'neural_architect', 'Neural Architect', 'Complete Neural Nexus', '🏗️');
    }
    // Transformer Master (complete level 10)
    if (levelId == 10 && !_earnedBadgeIds.contains('transformer_master')) {
      await _awardBadge(userId, 'transformer_master', 'Transformer Master', 'Complete the final level', '👑');
    }
    // Streak badges
    if (_currentUser!.currentStreak >= 7 && !_earnedBadgeIds.contains('streak_7')) {
      await _awardBadge(userId, 'streak_7', 'Week Warrior', '7-day streak', '🔥');
    }
    // XP milestones
    if (_currentUser!.totalXp >= 1000 && !_earnedBadgeIds.contains('xp_1k')) {
      await _awardBadge(userId, 'xp_1k', 'XP Hunter', 'Earn 1000 XP', '💰');
    }
    if (_currentUser!.totalXp >= 5000 && !_earnedBadgeIds.contains('xp_5k')) {
      await _awardBadge(userId, 'xp_5k', 'XP Legend', 'Earn 5000 XP', '🏆');
    }
  }

  Future<void> _awardBadge(int userId, String badgeId, String name, String desc, String icon) async {
    await _db.upsertBadge(userId, {
      'badge_id': badgeId, 'name': name, 'description': desc,
      'icon': icon, 'earned': 1, 'earned_date': DateTime.now().toIso8601String(),
    });
    _earnedBadgeIds.add(badgeId);
  }
}
