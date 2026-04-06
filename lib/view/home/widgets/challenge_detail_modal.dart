import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testes_permissoes/model/challenge_model.dart';
import 'package:testes_permissoes/model/touristSpot_model.dart';
import 'package:testes_permissoes/view/core/app_colors.dart';
import 'package:testes_permissoes/viewModel/achievement_viewModel.dart';
import 'package:testes_permissoes/viewModel/camera_viewModel.dart';
import 'package:testes_permissoes/viewModel/location_viewModel.dart';
import 'package:testes_permissoes/viewModel/validation_viewModel.dart';

class ChallengeDetailModal extends StatefulWidget {
  final Challenge challenge;
  final TouristSpot? spot;
  final int colorIndex;

  const ChallengeDetailModal({
    super.key,
    required this.challenge,
    required this.spot,
    required this.colorIndex,
  });

  @override
  State<ChallengeDetailModal> createState() => _ChallengeDetailModalState();
}

class _ChallengeDetailModalState extends State<ChallengeDetailModal> {
  late ValidationViewModel _validationVM;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _validationVM = context.read<ValidationViewModel>();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _validationVM.resetStatus();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final validationVM = context.watch<ValidationViewModel>();
    final cameraVM = context.watch<CameraViewModel>();
    final locationVM = context.watch<LocationViewModel>();
    final achievementVM = context.watch<AchievementViewmodel>();
    final isLoading = cameraVM.isLoading ||
        locationVM.isLoading ||
        validationVM.status == ValidationStatus.loading;
    final gradientStart = AppColors.cardGradientStart(widget.colorIndex);
    final gradientEnd = AppColors.cardGradientEnd(widget.colorIndex);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(top: 12, bottom: 0),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Image with gradient overlay
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                    child: Image.asset(
                      widget.challenge.partialImagePath,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) => Container(
                        height: 220,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [gradientStart, gradientEnd],
                          ),
                        ),
                        child: const Icon(
                          Icons.explore_rounded,
                          size: 72,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                  // Gradient overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            AppColors.surface,
                            AppColors.surface.withAlpha(0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    Text(
                      widget.challenge.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Hint
                    Text(
                      widget.challenge.hint,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                    // Location info
                    if (widget.spot != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: gradientStart.withAlpha(15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: gradientStart.withAlpha(50),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: gradientStart.withAlpha(30),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.place_rounded,
                                    size: 16,
                                    color: gradientStart,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    widget.spot!.region,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: gradientStart.withAlpha(30),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.radar_rounded,
                                    size: 16,
                                    color: gradientStart,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Raio de validação: ${widget.spot!.validationRadiusInMeters.toInt()} m',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    // Feedback
                    _buildFeedback(validationVM, achievementVM),
                    const SizedBox(height: 16),
                    // CTA Button
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: (isLoading ||
                                validationVM.status == ValidationStatus.success)
                            ? null
                            : LinearGradient(
                                colors: [gradientStart, gradientEnd],
                              ),
                      ),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (isLoading ||
                                  validationVM.status ==
                                      ValidationStatus.success)
                              ? Colors.grey[300]
                              : Colors.transparent,
                          foregroundColor: (isLoading ||
                                  validationVM.status ==
                                      ValidationStatus.success)
                              ? Colors.grey[600]
                              : Colors.white,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        icon: isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.camera_alt_rounded),
                        label: Text(
                          isLoading ? 'Validando...' : 'Fotografar e Validar',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: (isLoading ||
                                validationVM.status == ValidationStatus.success)
                            ? null
                            : () => validationVM.validate(
                                  widget.challenge,
                                  cameraVM,
                                  locationVM,
                                  achievementVM,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedback(
    ValidationViewModel validationVM,
    AchievementViewmodel achievementVM,
  ) {
    switch (validationVM.status) {
      case ValidationStatus.success:
        final achievement = achievementVM.getByChallengeId(widget.challenge.id);
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.success.withAlpha(100)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.success.withAlpha(30),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.emoji_events_rounded,
                      color: AppColors.success,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Figurinha desbloqueada!',
                        style: TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'Confira no seu álbum',
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (achievement != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    achievement.fullImagePath,
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ],
          ),
        );

      case ValidationStatus.failed:
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFEBEE),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.error.withAlpha(80)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.error.withAlpha(30),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.location_off_rounded,
                  color: AppColors.error,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Você não está no local correto.\nTente se aproximar mais!',
                  style: TextStyle(color: AppColors.error, fontSize: 13),
                ),
              ),
            ],
          ),
        );

      case ValidationStatus.locationError:
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3E0),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.orange.withAlpha(80)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.orange.withAlpha(30),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.location_searching_rounded,
                  color: Colors.orange,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Não foi possível obter sua localização.\nVerifique se o GPS está ativado e tente novamente.',
                  style: TextStyle(color: Colors.orange, fontSize: 13),
                ),
              ),
            ],
          ),
        );

      case ValidationStatus.loading:
      case ValidationStatus.idle:
        return const SizedBox.shrink();
    }
  }
}
