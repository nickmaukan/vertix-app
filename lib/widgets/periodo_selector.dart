// lib/widgets/periodo_selector.dart
// Selector de período (1, 2, 3, 5, 10 años)

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PeriodoSelector extends StatelessWidget {
  final int periodoSeleccionado;
  final ValueChanged<int> onPeriodoSelected;

  const PeriodoSelector({
    super.key,
    required this.periodoSeleccionado,
    required this.onPeriodoSelected,
  });

  static const List<int> _periodos = [1, 2, 3, 5, 10];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PERÍODO DE TIEMPO',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _periodos.map((periodo) {
            final isSelected = periodo == periodoSeleccionado;
            return GestureDetector(
              onTap: () => onPeriodoSelected(periodo),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primary
                        : const Color(0xFFE8ECF0),
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.primary.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  '$periodo ${periodo == 1 ? 'año' : 'años'}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Text(
          '▲ $periodoSeleccionado ${periodoSeleccionado == 1 ? 'año' : 'años'} seleccionado${periodoSeleccionado >= 5 ? ' — largo plazo' : ''}',
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
