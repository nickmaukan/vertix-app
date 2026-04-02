import 'package:flutter/material.dart';
import '../models/recommendation.dart';
import '../theme/app_theme.dart';

class RecommendationCard extends StatelessWidget {
  final Recommendation recommendation;
  final VoidCallback? onTap;
  final VoidCallback? onCompleteTap;

  const RecommendationCard({
    super.key,
    required this.recommendation,
    this.onTap,
    this.onCompleteTap,
  });

  Color get _statusColor {
    switch (recommendation.status) {
      case RecommendationStatus.pendiente:
        return AppTheme.secondary;
      case RecommendationStatus.completada:
        return AppTheme.success;
      case RecommendationStatus.rechazada:
        return AppTheme.textSecondary;
      case RecommendationStatus.expirada:
        return AppTheme.error;
      case RecommendationStatus.enRevision:
        return AppTheme.accent;
    }
  }

  Color get _typeColor {
    switch (recommendation.type) {
      case RecommendationType.comprar:
        return AppTheme.success;
      case RecommendationType.vender:
        return AppTheme.error;
      case RecommendationType.mantener:
        return AppTheme.textSecondary;
      case RecommendationType.rebalancear:
        return AppTheme.secondary;
      case RecommendationType.diversificar:
        return AppTheme.accent;
      case RecommendationType.esperar:
        return AppTheme.textSecondary;
    }
  }

  IconData get _typeIcon {
    switch (recommendation.type) {
      case RecommendationType.comprar:
        return Icons.add_circle_outline;
      case RecommendationType.vender:
        return Icons.remove_circle_outline;
      case RecommendationType.mantener:
        return Icons.pause_circle_outline;
      case RecommendationType.rebalancear:
        return Icons.balance;
      case RecommendationType.diversificar:
        return Icons.pie_chart_outline;
      case RecommendationType.esperar:
        return Icons.hourglass_empty;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border(
            left: BorderSide(
              color: _typeColor,
              width: 4,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _typeIcon,
                        size: 20,
                        color: _typeColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          recommendation.type.displayName,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: _typeColor,
                          ),
                        ),
                      ),
                      _StatusBadge(
                        status: recommendation.status,
                        color: _statusColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    recommendation.text,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        recommendation.timeAgo,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.person_outline,
                        size: 14,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        recommendation.coachName,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (recommendation.status == RecommendationStatus.pendiente)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onCompleteTap,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.success,
                          side: const BorderSide(color: AppTheme.success),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Ya la hice',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onTap,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primary,
                          side: const BorderSide(color: AppTheme.primary),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Ver detalle',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final RecommendationStatus status;
  final Color color;

  const _StatusBadge({
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
