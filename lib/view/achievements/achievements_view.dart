import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testes_permissoes/model/achievement_model.dart';
import 'package:testes_permissoes/model/challenge_model.dart';
import 'package:testes_permissoes/view/core/app_colors.dart';
import 'package:testes_permissoes/viewModel/achievement_viewModel.dart';
import 'package:testes_permissoes/viewModel/challenge_viewModel.dart';
import 'widgets/achievement_detail_modal.dart';

class AchievementsView extends StatelessWidget {
  const AchievementsView({super.key});

  @override
  Widget build(BuildContext context) {
    final achievementVM = context.watch<AchievementViewmodel>();
    final challengeVM = context.watch<ChallengeViewModel>();

    final achievements = achievementVM.achievements;
    final unlockedCount = achievements.where((a) => a.isUnlocked).length;
    final total = achievements.length;
    final progress = total > 0 ? unlockedCount / total : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      body: CustomScrollView(
        slivers: [
          // Album header
          SliverToBoxAdapter(
            child: _AlbumHeader(
              unlockedCount: unlockedCount,
              total: total,
              progress: progress,
            ),
          ),
          // Grid of sticker slots
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final achievement = achievements[index];
                  final challenge = challengeVM.challenges
                      .cast<Challenge?>()
                      .firstWhere(
                        (c) => c?.id == achievement.challengeId,
                        orElse: () => null,
                      );

                  return GestureDetector(
                    onTap: () {
                      if (challenge == null) return;
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => AchievementDetailModal(
                          achievement: achievement,
                          challenge: challenge,
                          colorIndex: index,
                        ),
                      );
                    },
                    child: _StickerSlot(
                      achievement: achievement,
                      challengeTitle: challenge?.title ?? '',
                      colorIndex: index,
                    ),
                  );
                },
                childCount: achievements.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Album Header ───────────────────────────────────────────────────────────

class _AlbumHeader extends StatelessWidget {
  final int unlockedCount;
  final int total;
  final double progress;

  const _AlbumHeader({
    required this.unlockedCount,
    required this.total,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Stack(
        children: [
          // Background gradient
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 12,
              20,
              28,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6A1B9A), Color(0xFFAB47BC), Color(0xFFCE93D8)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back + title row
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(40),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Meu Álbum',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Album cover card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(30),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Album icon
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFD600), Color(0xFFFF6B35)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Text(
                            '⭐',
                            style: TextStyle(fontSize: 32),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Figurinhas de Brasília',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$unlockedCount de $total figurinhas coletadas',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Progress bar
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 8,
                                backgroundColor: Colors.grey[200],
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFFFFD600),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Decorative dots
          Positioned(
            right: 30,
            top: 20,
            child: Opacity(
              opacity: 0.2,
              child: Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Sticker Slot ────────────────────────────────────────────────────────────

class _StickerSlot extends StatelessWidget {
  final Achievement achievement;
  final String challengeTitle;
  final int colorIndex;

  const _StickerSlot({
    required this.achievement,
    required this.challengeTitle,
    required this.colorIndex,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.stickerAccent(colorIndex);
    final gradientStart = AppColors.cardGradientStart(colorIndex);
    final gradientEnd = AppColors.cardGradientEnd(colorIndex);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: achievement.isUnlocked ? accent : Colors.grey[300]!,
          width: achievement.isUnlocked ? 2.5 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: achievement.isUnlocked
                ? accent.withAlpha(60)
                : Colors.black.withAlpha(15),
            blurRadius: achievement.isUnlocked ? 16 : 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Sticker image area
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: achievement.isUnlocked
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          achievement.fullImagePath,
                          fit: BoxFit.cover,
                        ),
                        // Shiny top overlay
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 50,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.white.withAlpha(60),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        // "Coletado" badge
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 10,
                                  color: Colors.black87,
                                ),
                                SizedBox(width: 2),
                                Text(
                                  'Coletado',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : _LockedStickerSlot(
                      imagePath: achievement.fullImagePath,
                      gradientStart: gradientStart,
                      gradientEnd: gradientEnd,
                    ),
            ),
          ),
          // Title area
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: achievement.isUnlocked
                  ? accent.withAlpha(15)
                  : Colors.grey[50],
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(16),
              ),
            ),
            child: Text(
              achievement.isUnlocked ? challengeTitle : '???',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: achievement.isUnlocked ? accent : Colors.grey[400],
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Locked Sticker ──────────────────────────────────────────────────────────

class _LockedStickerSlot extends StatelessWidget {
  final String imagePath;
  final Color gradientStart;
  final Color gradientEnd;

  const _LockedStickerSlot({
    required this.imagePath,
    required this.gradientStart,
    required this.gradientEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Grayscale image
        ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0,      0,      0,      0.3, 0,
          ]),
          child: Image.asset(imagePath, fit: BoxFit.cover),
        ),
        // Color gradient tint
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                gradientStart.withAlpha(60),
                gradientEnd.withAlpha(40),
              ],
            ),
          ),
        ),
        // Dotted pattern overlay
        CustomPaint(
          painter: _DotPatternPainter(color: Colors.white.withAlpha(40)),
        ),
        // Lock icon
        Center(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(220),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(30),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Icon(
              Icons.lock_rounded,
              size: 24,
              color: gradientStart,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Dot Pattern Painter ─────────────────────────────────────────────────────

class _DotPatternPainter extends CustomPainter {
  final Color color;
  _DotPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const spacing = 14.0;
    const radius = 2.0;
    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPatternPainter old) => old.color != color;
}
