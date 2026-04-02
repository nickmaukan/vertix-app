enum ProfileType {
  conservador,
  equilibrado,
  agresivo,
  defensivo,
}

extension ProfileTypeExtension on ProfileType {
  String get displayName {
    switch (this) {
      case ProfileType.conservador:
        return 'Conservador';
      case ProfileType.equilibrado:
        return 'Equilibrado';
      case ProfileType.agresivo:
        return 'Agresivo';
      case ProfileType.defensivo:
        return 'Defensivo';
    }
  }

  String get description {
    switch (this) {
      case ProfileType.conservador:
        return 'Para quienes priorizan la seguridad';
      case ProfileType.equilibrado:
        return 'El punto medio ideal';
      case ProfileType.agresivo:
        return 'Máximo crecimiento';
      case ProfileType.defensivo:
        return 'Protección del patrimonio';
    }
  }
}
