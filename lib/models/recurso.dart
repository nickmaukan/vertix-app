class Recurso {
  final String id;
  final String titulo;
  final String descripcion;
  final String imagenUrl;
  final String downloadUrl;
  final String categoria;
  final String tipoArchivo; // pdf, epub, zip, etc.

  const Recurso({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.imagenUrl,
    required this.downloadUrl,
    required this.categoria,
    this.tipoArchivo = 'pdf',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
        'descripcion': descripcion,
        'imagenUrl': imagenUrl,
        'downloadUrl': downloadUrl,
        'categoria': categoria,
        'tipoArchivo': tipoArchivo,
      };

  factory Recurso.fromJson(Map<String, dynamic> json) => Recurso(
        id: json['id'] ?? '',
        titulo: json['titulo'] ?? '',
        descripcion: json['descripcion'] ?? '',
        imagenUrl: json['imagenUrl'] ?? '',
        downloadUrl: json['downloadUrl'] ?? '',
        categoria: json['categoria'] ?? 'General',
        tipoArchivo: json['tipoArchivo'] ?? 'pdf',
      );
}
