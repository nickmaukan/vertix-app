// lib/widgets/perfil_selector.dart
// Selector de 4 perfiles de inversión

import 'package:flutter/material.dart';
import '../models/simulacion.dart';
import '../theme/app_theme.dart';

class PerfilSelector extends StatelessWidget {
  final TipoPerfil? perfilSeleccionado;
  final ValueChanged<TipoPerfil> onPerfilSelected;

  const PerfilSelector({
    super.key,
    required this.perfilSeleccionado,
    required this.onPerfilSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PERFIL DE RIESGO',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: TipoPerfil.values.map((perfil) {
            final isSelected = perfil == perfilSeleccionado;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _PerfilCard(
                  perfil: perfil,
                  isSelected: isSelected,
                  onTap: () => onPerfilSelected(perfil),
                ),
              ),
            );
          }).toList(),
        ),
        if (perfilSeleccionado != null) ...[
          const SizedBox(height: 16),
          _PerfilInfoCard(perfil: perfilSeleccionado!),
        ],
      ],
    );
  }
}

class _PerfilCard extends StatelessWidget {
  final TipoPerfil perfil;
  final bool isSelected;
  final VoidCallback onTap;

  const _PerfilCard({
    required this.perfil,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.secondary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.secondary : const Color(0xFFE8ECF0),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.secondary.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              perfil.icono,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              perfil.nombre,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _PerfilInfoCard extends StatelessWidget {
  final TipoPerfil perfil;

  const _PerfilInfoCard({required this.perfil});

  @override
  Widget build(BuildContext context) {
    final (rMin, rMax) = perfil.rangoRendimientoAnual;
    final rendimiento = '${(rMin * 100).toStringAsFixed(0)}-${(rMax * 100).toStringAsFixed(0)}%';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.secondary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                perfil.icono,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Perfil ${perfil.nombre}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$rendimiento anual',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            perfil.descripcion,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Composición: ${perfil.composicion}',
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
