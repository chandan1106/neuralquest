import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';
import '../../data/levels_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameState>(builder: (context, gs, _) {
      final user = gs.currentUser;
      if (user == null) return const SizedBox();
      final completedLevels = gs.progressList.where((p) => p.completed).length;
      final totalStars = gs.progressList.fold(0, (sum, p) => sum + p.stars);
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.bgDark, Color(0xFF0E1229)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                const SizedBox(height: 10),
                // Avatar
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(24),
                    boxShadow: AppTheme.glowShadow(AppTheme.primaryPurple),
                  ),
                  child: Center(child: Text(user.displayName.isNotEmpty ? user.displayName[0].toUpperCase() : '?',
                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white))),
                ),
                const SizedBox(height: 16),
                Text(user.displayName, style: Theme.of(context).textTheme.displayMedium),
                Text('@${user.username}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 14)),
                const SizedBox(height: 24),
                // Stats grid
                Row(children: [
                  _statChip('⭐', '${user.totalXp}', 'Total XP', AppTheme.xpGold),
                  const SizedBox(width: 10),
                  _statChip('🔥', '${user.longestStreak}', 'Best Streak', AppTheme.accentOrange),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  _statChip('✅', '$completedLevels/${allLevels.length}', 'Levels', AppTheme.accentGreen),
                  const SizedBox(width: 10),
                  _statChip('🌟', '$totalStars/${allLevels.length * 3}', 'Stars', AppTheme.starActive),
                ]),
                const SizedBox(height: 24),
                // Progress chart
                _buildProgressChart(context, gs),
                const SizedBox(height: 24),
                // Badges
                _buildBadgesSection(context, gs),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      );
    });
  }

  Widget _statChip(String emoji, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color)),
            Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ]),
        ]),
      ),
    );
  }

  Widget _buildProgressChart(BuildContext context, GameState gs) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Level Accuracy', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 100,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(sideTitles: SideTitles(
                showTitles: true, reservedSize: 24,
                getTitlesWidget: (v, _) => Text('L${v.toInt() + 1}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
              )),
              leftTitles: AxisTitles(sideTitles: SideTitles(
                showTitles: true, reservedSize: 32,
                getTitlesWidget: (v, _) => Text('${v.toInt()}%', style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
              )),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: false),
            gridData: FlGridData(
              show: true, drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(color: Colors.white.withValues(alpha: 0.05), strokeWidth: 1),
            ),
            barGroups: List.generate(allLevels.length, (i) {
              final p = gs.getProgressForLevel(i + 1);
              final acc = (p?.accuracy ?? 0) * 100;
              return BarChartGroupData(x: i, barRods: [
                BarChartRodData(
                  toY: acc, width: 16,
                  gradient: LinearGradient(colors: [allLevels[i].color, allLevels[i].secondaryColor], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ]);
            }),
          )),
        ),
      ]),
    );
  }

  Widget _buildBadgesSection(BuildContext context, GameState gs) {
    final allBadges = [
      {'id': 'first_blood', 'name': 'First Blood', 'desc': 'Complete first level', 'icon': '🗡️'},
      {'id': 'perfectionist', 'name': 'Perfectionist', 'desc': '3 stars on any level', 'icon': '⭐'},
      {'id': 'math_wizard', 'name': 'Math Wizard', 'desc': 'Complete math levels', 'icon': '🧙'},
      {'id': 'neural_architect', 'name': 'Neural Architect', 'desc': 'Complete Neural Nexus', 'icon': '🏗️'},
      {'id': 'transformer_master', 'name': 'Transformer Master', 'desc': 'Complete final level', 'icon': '👑'},
      {'id': 'streak_7', 'name': 'Week Warrior', 'desc': '7-day streak', 'icon': '🔥'},
      {'id': 'xp_1k', 'name': 'XP Hunter', 'desc': 'Earn 1000 XP', 'icon': '💰'},
      {'id': 'xp_5k', 'name': 'XP Legend', 'desc': 'Earn 5000 XP', 'icon': '🏆'},
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Badges', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Wrap(spacing: 12, runSpacing: 12, children: allBadges.map((b) {
          final earned = gs.earnedBadgeIds.contains(b['id']);
          return Container(
            width: 72, height: 90,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: earned ? AppTheme.xpGold.withValues(alpha: 0.1) : AppTheme.bgCardLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: earned ? AppTheme.xpGold.withValues(alpha: 0.5) : Colors.transparent),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(earned ? (b['icon'] as String) : '🔒', style: TextStyle(fontSize: 28, color: earned ? null : AppTheme.textMuted.withValues(alpha: 0.3))),
              const SizedBox(height: 4),
              Text(b['name'] as String, style: TextStyle(fontSize: 9, color: earned ? AppTheme.xpGold : AppTheme.textMuted, fontWeight: FontWeight.w600), textAlign: TextAlign.center, maxLines: 2),
            ]),
          );
        }).toList()),
      ]),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppTheme.bgCard, border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05)))),
      child: BottomNavigationBar(
        currentIndex: 2,
        backgroundColor: Colors.transparent,
        selectedItemColor: AppTheme.primaryCyan,
        unselectedItemColor: AppTheme.textMuted,
        type: BottomNavigationBarType.fixed, elevation: 0,
        onTap: (i) {
          if (i == 0) Navigator.pushReplacementNamed(context, '/home');
          if (i == 1) Navigator.pushReplacementNamed(context, '/journey');
          if (i == 2) {}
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
