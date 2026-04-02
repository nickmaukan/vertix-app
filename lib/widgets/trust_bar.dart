import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrustBar extends StatelessWidget {
  const TrustBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      color: AppTheme.primary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _TrustItem(
            icon: Icons.people_outline,
            number: '+50',
            label: 'Clientes',
          ),
          _TrustItem(
            icon: Icons.trending_up,
            number: '5+',
            label: 'Años exp.',
          ),
          _TrustItem(
            icon: Icons.attach_money,
            number: '\$2M+',
            label: 'Asesorados',
          ),
          _TrustItem(
            icon: Icons.schedule,
            number: '24h',
            label: 'Respuesta',
          ),
        ],
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  final IconData icon;
  final String number;
  final String label;

  const _TrustItem({
    required this.icon,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.secondary, size: 24),
        const SizedBox(height: 8),
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
