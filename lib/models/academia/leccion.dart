enum LessonType { video, text, quiz, workshop }

enum LessonStatus { notStarted, inProgress, completed }

class Leccion {
  final String id;
  final String titulo;
  final String duracion;
  final LessonType tipo;
  final String contenido;
  final List<String> tags;

  const Leccion({
    required this.id,
    required this.titulo,
    required this.duracion,
    this.tipo = LessonType.text,
    this.contenido = '',
    this.tags = const [],
  });

  Leccion copyWith({
    String? id,
    String? titulo,
    String? duracion,
    LessonType? tipo,
    String? contenido,
    List<String>? tags,
  }) {
    return Leccion(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      duracion: duracion ?? this.duracion,
      tipo: tipo ?? this.tipo,
      contenido: contenido ?? this.contenido,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'duracion': duracion,
      'tipo': tipo.index,
      'contenido': contenido,
      'tags': tags,
    };
  }

  factory Leccion.fromJson(Map<String, dynamic> json) {
    return Leccion(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      duracion: json['duracion'] as String,
      tipo: LessonType.values[json['tipo'] as int? ?? 0],
      contenido: json['contenido'] as String? ?? '',
      tags: List<String>.from(json['tags'] as List? ?? []),
    );
  }
}

class LessonProgress {
  final String leccionId;
  final LessonStatus status;
  final DateTime? completedAt;

  const LessonProgress({
    required this.leccionId,
    this.status = LessonStatus.notStarted,
    this.completedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'leccionId': leccionId,
      'status': status.index,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory LessonProgress.fromJson(Map<String, dynamic> json) {
    return LessonProgress(
      leccionId: json['leccionId'] as String,
      status: LessonStatus.values[json['status'] as int? ?? 0],
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  LessonProgress copyWith({
    String? leccionId,
    LessonStatus? status,
    DateTime? completedAt,
  }) {
    return LessonProgress(
      leccionId: leccionId ?? this.leccionId,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}