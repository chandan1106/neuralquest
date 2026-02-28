import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';
import '../../data/levels_data.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameState>(builder: (context, gs, _) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.bgDark, Color(0xFF0E1229)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: SafeArea(
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(children: [
                  Text('Level Map', style: Theme.of(context).textTheme.displayMedium),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.star, color: AppTheme.xpGold, size: 18),
                      const SizedBox(width: 4),
                      Text('${gs.currentUser?.totalXp ?? 0}', style: const TextStyle(color: AppTheme.xpGold, fontWeight: FontWeight.w700)),
                    ]),
                  ),
                ]),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: allLevels.length,
                  itemBuilder: (ctx, i) => _buildLevelNode(context, gs, allLevels[i], i),
                ),
              ),
            ]),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      );
    });
  }

  Widget _buildLevelNode(BuildContext context, GameState gs, dynamic level, int index) {
    final unlocked = gs.isLevelUnlocked(level.id);
    final progress = gs.getProgressForLevel(level.id);
    final stars = progress?.stars ?? 0;
    final completed = progress?.completed ?? false;
    final isLeft = index % 2 == 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (!isLeft) const SizedBox(width: 60),
          Expanded(
            child: GestureDetector(
              onTap: unlocked ? () => Navigator.pushNamed(context, '/level', arguments: level.id) : null,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: unlocked ? 1.0 : 0.4,
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: unlocked
                        ? LinearGradient(colors: [level.color.withValues(alpha: 0.25), level.secondaryColor.withValues(alpha: 0.12)])
                        : null,
                    color: unlocked ? null : AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: completed ? AppTheme.accentGreen.withValues(alpha: 0.6)
                          : unlocked ? level.color.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.05),
                      width: completed ? 2 : 1,
                    ),
                    boxShadow: unlocked ? [BoxShadow(color: level.color.withValues(alpha: 0.15), blurRadius: 16)] : null,
                  ),
                  child: Row(children: [
                    Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        gradient: unlocked ? LinearGradient(colors: [level.color, level.secondaryColor]) : null,
                        color: unlocked ? null : AppTheme.bgCardLight,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        unlocked ? level.icon : Icons.lock,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Level ${level.id}', style: TextStyle(fontSize: 11, color: level.color, fontWeight: FontWeight.w600)),
                      Text(level.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(level.subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                      if (completed) ...[
                        const SizedBox(height: 6),
                        Row(children: List.generate(3, (s) => Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(Icons.star, size: 18, color: s < stars ? AppTheme.starActive : AppTheme.starInactive),
                        ))),
                      ],
                    ])),
                    if (unlocked && !completed)
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [level.color, level.secondaryColor]),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.play_arrow, color: Colors.white, size: 20),
                      ),
                    if (completed)
                      const Icon(Icons.check_circle, color: AppTheme.accentGreen, size: 28),
                  ]),
                ),
              ),
            ),
          ),
          if (isLeft) const SizedBox(width: 60),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppTheme.bgCard, border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05)))),
      child: BottomNavigationBar(
        currentIndex: 1,
        backgroundColor: Colors.transparent,
        selectedItemColor: AppTheme.primaryCyan,
        unselectedItemColor: AppTheme.textMuted,
        type: BottomNavigationBarType.fixed, elevation: 0,
        onTap: (i) {
          if (i == 0) Navigator.pushReplacementNamed(context, '/home');
          if (i == 1) {}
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
