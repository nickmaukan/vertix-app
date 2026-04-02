import 'package:flutter/material.dart';
import '../widgets/profile_card.dart';
import '../theme/app_theme.dart';

class ProfilesScreen extends StatelessWidget {
  const ProfilesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfiles'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Encontrá el perfil que va contigo',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ProfileCard(
            name: 'Conservador',
            subtitle: 'Para quienes priorizan la seguridad',
            rangeReturn: '4-6%',
            tags: [
              'ETF de bonos gubernamentales',
              'Cash y depósitos',
              'Máxima estabilidad',
              'Ideal para corto plazo',
            ],
            accentColor: AppTheme.success,
          ),
          ProfileCard(
            name: 'Equilibrado',
            subtitle: 'El punto medio ideal',
            rangeReturn: '5-8%',
            tags: [
              '60% equity / 40% bonos',
              'Diversificación amplia',
              'Rebalanceo trimestral',
              'Para mediano plazo',
            ],
            accentColor: AppTheme.accent,
          ),
          ProfileCard(
            name: 'Agresivo',
            subtitle: 'Máximo crecimiento',
            rangeReturn: '8-12%',
            tags: [
              '90% equity',
              'ETF de tecnología y growth',
              'Exposición a США y Latam',
              'Para largo plazo',
            ],
            accentColor: AppTheme.error,
          ),
          ProfileCard(
            name: 'Defensivo',
            subtitle: 'Protección del patrimonio',
            rangeReturn: '2-4%',
            tags: [
              'Capital protegido',
              'Cash y depósitos',
              'Cero exposición equity',
              'Resistente a crisis',
            ],
            accentColor: AppTheme.primary,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.info_outline, color: AppTheme.textSecondary, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Nota importante',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Los retornos son estimaciones basadas en datos históricos. No garantizan rendimientos futuros. Invertir implica riesgo de pérdida.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
