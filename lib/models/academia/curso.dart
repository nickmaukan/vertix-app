import 'leccion.dart';

enum CourseLevel { basic, intermediate, advanced }

class Curso {
  final String id;
  final String titulo;
  final String descripcion;
  final String icono;
  final List<Leccion> lecciones;
  final String? prerrequisitoId;
  final CourseLevel nivel;
  final int duracionTotalMin;

  const Curso({
    required this.id,
    required this.titulo,
    required this.descripcion,
    this.icono = '📚',
    this.lecciones = const [],
    this.prerrequisitoId,
    this.nivel = CourseLevel.basic,
    this.duracionTotalMin = 0,
  });

  int get cantidadLecciones => lecciones.length;

  int get duracionEstimadaMinutos {
    if (duracionTotalMin > 0) return duracionTotalMin;
    return lecciones.fold(0, (sum, l) {
      final mins = int.tryParse(l.duracion.split(' ').first) ?? 0;
      return sum + mins;
    });
  }

  String get nivelLabel {
    switch (nivel) {
      case CourseLevel.basic:
        return 'Básico';
      case CourseLevel.intermediate:
        return 'Intermedio';
      case CourseLevel.advanced:
        return 'Avanzado';
    }
  }

  String get nivelEmoji {
    switch (nivel) {
      case CourseLevel.basic:
        return '🟢';
      case CourseLevel.intermediate:
        return '🟡';
      case CourseLevel.advanced:
        return '🔴';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'icono': icono,
      'lecciones': lecciones.map((l) => l.toJson()).toList(),
      'prerrequisitoId': prerrequisitoId,
      'nivel': nivel.index,
      'duracionTotalMin': duracionTotalMin,
    };
  }

  factory Curso.fromJson(Map<String, dynamic> json) {
    return Curso(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String,
      icono: json['icono'] as String? ?? '📚',
      lecciones: (json['lecciones'] as List?)
              ?.map((l) => Leccion.fromJson(l as Map<String, dynamic>))
              .toList() ??
          [],
      prerrequisitoId: json['prerrequisitoId'] as String?,
      nivel: CourseLevel.values[json['nivel'] as int? ?? 0],
      duracionTotalMin: json['duracionTotalMin'] as int? ?? 0,
    );
  }

  Curso copyWith({
    String? id,
    String? titulo,
    String? descripcion,
    String? icono,
    List<Leccion>? lecciones,
    String? prerrequisitoId,
    CourseLevel? nivel,
    int? duracionTotalMin,
  }) {
    return Curso(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      icono: icono ?? this.icono,
      lecciones: lecciones ?? this.lecciones,
      prerrequisitoId: prerrequisitoId ?? this.prerrequisitoId,
      nivel: nivel ?? this.nivel,
      duracionTotalMin: duracionTotalMin ?? this.duracionTotalMin,
    );
  }
}

class CourseProgress {
  final String cursoId;
  final int leccionesCompletadas;
  final bool isCompleted;
  final DateTime? completedAt;

  const CourseProgress({
    required this.cursoId,
    this.leccionesCompletadas = 0,
    this.isCompleted = false,
    this.completedAt,
  });

  double completionPercentage(int totalLecciones) {
    if (totalLecciones == 0) return 0.0;
    return (leccionesCompletadas / totalLecciones) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'cursoId': cursoId,
      'leccionesCompletadas': leccionesCompletadas,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory CourseProgress.fromJson(Map<String, dynamic> json) {
    return CourseProgress(
      cursoId: json['cursoId'] as String,
      leccionesCompletadas: json['leccionesCompletadas'] as int? ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  CourseProgress copyWith({
    String? cursoId,
    int? leccionesCompletadas,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return CourseProgress(
      cursoId: cursoId ?? this.cursoId,
      leccionesCompletadas: leccionesCompletadas ?? this.leccionesCompletadas,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}