import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/plan_card.dart';
import '../theme/app_theme.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Elegí el plan que mejor se adapte a ti',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          PlanCard(
            name: 'Entrada',
            price: '\$20',
            subtitle: 'Ideal para comenzar',
            accentColor: AppTheme.textSecondary,
            features: [
              'Consulta inicial por Telegram',
              'Análisis de perfil de riesgo',
              'Orientación educativa',
              'Recomendaciones básicas',
            ],
          ),
          PlanCard(
            name: 'Fundación',
            price: '\$350',
            subtitle: 'Tu portafolio listo',
            isPopular: true,
            accentColor: AppTheme.accent,
            features: [
              'Portafolio personalizado de ETFs',
              'Estrategia de inversión clara',
              'Explicación de cada posición',
              'Video llamada de 60 minutos',
              'Acceso por email para dudas',
            ],
          ),
          PlanCard(
            name: 'Seguimiento',
            price: '\$149/mes',
            subtitle: 'Soporte continuo',
            accentColor: AppTheme.success,
            features: [
              'Todo lo de Fundación',
              'Revisiones mensuales',
              'Acceso directo por Telegram',
              'Alertas de rebalanceo',
              'Reportes trimestrales',
            ],
          ),
          PlanCard(
            name: 'Performance',
            price: '0% + 15%',
            subtitle: 'Para grandes inversores',
            accentColor: AppTheme.secondary,
            features: [
              'Gestión activa completa',
              'Portafolio desde \$50K',
              'Solo pagas si ganas más que el mercado',
              'Reportes semanales',
              'Alertas de rebalanceo',
              'Canal privado de Telegram',
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppTheme.textSecondary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Coaching educativo. No soy asesor financiero registrado.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _openTelegram(),
              child: const Text('Elegir un plan'),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _openTelegram() async {
    final uri = Uri.parse('https://t.me/Maukanx?text=Hola%2C%20me%20interesa%20el%20plan%20de%20coaching');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
