enum RecommendationType {
  comprar,
  vender,
  mantener,
  rebalancear,
  diversificar,
  esperar,
}

enum RecommendationStatus {
  pendiente,
  completada,
  rechazada,
  expirada,
  enRevision,
}

extension RecommendationTypeExtension on RecommendationType {
  String get displayName {
    switch (this) {
      case RecommendationType.comprar:
        return 'Comprar';
      case RecommendationType.vender:
        return 'Vender';
      case RecommendationType.mantener:
        return 'Mantener';
      case RecommendationType.rebalancear:
        return 'Rebalancear';
      case RecommendationType.diversificar:
        return 'Diversificar';
      case RecommendationType.esperar:
        return 'Esperar';
    }
  }

  String get icon {
    switch (this) {
      case RecommendationType.comprar:
        return '📥';
      case RecommendationType.vender:
        return '📤';
      case RecommendationType.mantener:
        return '⏸️';
      case RecommendationType.rebalancear:
        return '⚖️';
      case RecommendationType.diversificar:
        return '📊';
      case RecommendationType.esperar:
        return '⏳';
    }
  }
}

extension RecommendationStatusExtension on RecommendationStatus {
  String get displayName {
    switch (this) {
      case RecommendationStatus.pendiente:
        return 'Pendiente';
      case RecommendationStatus.completada:
        return 'Completada';
      case RecommendationStatus.rechazada:
        return 'Rechazada';
      case RecommendationStatus.expirada:
        return 'Expirada';
      case RecommendationStatus.enRevision:
        return 'En revisión';
    }
  }
}

class Recommendation {
  final String id;
  final String coachName;
  final RecommendationType type;
  final RecommendationStatus status;
  final String text;
  final DateTime date;
  final DateTime? expiresAt;

  Recommendation({
    required this.id,
    required this.coachName,
    required this.type,
    required this.status,
    required this.text,
    required this.date,
    this.expiresAt,
  });

  String get timeAgo {
    final diff = DateTime.now().difference(date);
    if (diff.inDays > 30) {
      return 'Hace ${(diff.inDays / 30).floor()} mes${diff.inDays >= 60 ? 'es' : ''}';
    } else if (diff.inDays > 0) {
      return 'Hace ${diff.inDays} día${diff.inDays > 1 ? 's' : ''}';
    } else if (diff.inHours > 0) {
      return 'Hace ${diff.inHours} hora${diff.inHours > 1 ? 's' : ''}';
    } else {
      return 'Hace poco';
    }
  }

  factory Recommendation.mock({
    required String text,
    required DateTime date,
    RecommendationType type = RecommendationType.rebalancear,
    RecommendationStatus status = RecommendationStatus.pendiente,
    String coachName = 'Carlos M.',
  }) {
    return Recommendation(
      id: 'rec_${date.millisecondsSinceEpoch}',
      coachName: coachName,
      type: type,
      status: status,
      text: text,
      date: date,
    );
  }
}
