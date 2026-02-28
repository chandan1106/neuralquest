import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameState>(builder: (context, gs, _) {
      final user = gs.currentUser;
      if (user == null) return const SizedBox();
      // Calculate XP level thresholds
      final levelThresholds = [0, 100, 250, 450, 700, 1000, 1400, 1900, 2500, 3200, 5000];
      int playerRank = 0;
      for (int i = levelThresholds.length - 1; i >= 0; i--) {
        if (user.totalXp >= levelThresholds[i]) { playerRank = i; break; }
      }
      final nextThreshold = playerRank < levelThresholds.length - 1 ? levelThresholds[playerRank + 1] : levelThresholds.last;
      final prevThreshold = levelThresholds[playerRank];
      final xpProgress = nextThreshold > prevThreshold
          ? (user.totalXp - prevThreshold) / (nextThreshold - prevThreshold)
          : 1.0;

      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.bgDark, Color(0xFF0E1229)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _buildHeader(context, user, gs),
                const SizedBox(height: 24),
                _buildXpCard(context, user, xpProgress, playerRank),
                const SizedBox(height: 20),
                _buildStatsRow(context, user, gs),
                const SizedBox(height: 24),
                _buildQuickPlay(context),
                const SizedBox(height: 24),
                _buildRecentBadges(context, gs),
              ]),
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context, 0),
      );
    });
  }

  Widget _buildHeader(BuildContext context, dynamic user, GameState gs) {
    return Row(children: [
      Container(
        width: 52, height: 52,
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(child: Text(user.displayName.isNotEmpty ? user.displayName[0].toUpperCase() : '?',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white))),
      ),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Welcome back,', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
        Text(user.displayName, style: Theme.of(context).textTheme.titleLarge),
      ])),
      if (user.currentStreak > 0)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: AppTheme.fireGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Text('🔥', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 4),
            Text('${user.currentStreak}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
          ]),
        ),
      const SizedBox(width: 8),
      IconButton(
        icon: const Icon(Icons.logout, color: AppTheme.textMuted),
        onPressed: () { gs.logout(); Navigator.pushReplacementNamed(context, '/login'); },
      ),
    ]);
  }

  Widget _buildXpCard(BuildContext context, dynamic user, double xpProgress, int rank) {
    final rankNames = ['Beginner', 'Novice', 'Learner', 'Apprentice', 'Practitioner', 'Engineer', 'Specialist', 'Expert', 'Master', 'Grandmaster', 'AI Legend'];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.glowShadow(AppTheme.primaryPurple),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.star, color: AppTheme.xpGold, size: 28),
          const SizedBox(width: 8),
          Text('${user.totalXp} XP', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
            child: Text(rankNames[rank], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
          ),
        ]),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: xpProgress.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            valueColor: const AlwaysStoppedAnimation(AppTheme.xpGold),
          ),
        ),
        const SizedBox(height: 8),
        Text('Next rank unlocks soon!', style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
      ]),
    );
  }

  Widget _buildStatsRow(BuildContext context, dynamic user, GameState gs) {
    final completedLevels = gs.progressList.where((p) => p.completed).length;
    return Row(children: [
      _statCard(context, Icons.layers, '$completedLevels/${gs.totalLevels}', 'Levels', AppTheme.primaryCyan),
      const SizedBox(width: 12),
      _statCard(context, Icons.local_fire_department, '${user.longestStreak}', 'Best Streak', AppTheme.accentOrange),
      const SizedBox(width: 12),
      _statCard(context, Icons.emoji_events, '${gs.earnedBadgeIds.length}', 'Badges', AppTheme.accentYellow),
    ]);
  }

  Widget _statCard(BuildContext context, IconData icon, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
        ]),
      ),
    );
  }

  Widget _buildQuickPlay(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/journey'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF1E2345), Color(0xFF252B50)]),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.primaryCyan.withValues(alpha: 0.3)),
        ),
        child: Row(children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppTheme.accentGreen, AppTheme.primaryCyan]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.play_arrow_rounded, size: 36, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Continue Learning', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('Pick up where you left off', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
          ])),
          const Icon(Icons.arrow_forward_ios, color: AppTheme.textMuted, size: 18),
        ]),
      ),
    );
  }

  Widget _buildRecentBadges(BuildContext context, GameState gs) {
    if (gs.earnedBadgeIds.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          const Text('🎯', style: TextStyle(fontSize: 36)),
          const SizedBox(height: 8),
          Text('No badges yet', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Complete levels to earn badges!', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
        ]),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Recent Badges', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 10, children: gs.earnedBadgeIds.take(6).map((id) {
        final icons = {'first_blood': '🗡️', 'perfectionist': '⭐', 'math_wizard': '🧙', 'neural_architect': '🏗️',
          'transformer_master': '👑', 'streak_7': '🔥', 'xp_1k': '💰', 'xp_5k': '🏆'};
        return Container(
          width: 60, height: 60,
          decoration: BoxDecoration(
            color: AppTheme.bgCardLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.xpGold.withValues(alpha: 0.4)),
          ),
          child: Center(child: Text(icons[id] ?? '🏅', style: const TextStyle(fontSize: 28))),
        );
      }).toList()),
    ]);
  }

  Widget _buildBottomNav(BuildContext context, int current) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
      ),
      child: BottomNavigationBar(
        currentIndex: current,
        backgroundColor: Colors.transparent,
        selectedItemColor: AppTheme.primaryCyan,
        unselectedItemColor: AppTheme.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        onTap: (i) {
          if (i == 0) Navigator.pushReplacementNamed(context, '/home');
          if (i == 1) Navigator.pushReplacementNamed(context, '/journey');
          if (i == 2) Navigator.pushReplacementNamed(context, '/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Journey'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
