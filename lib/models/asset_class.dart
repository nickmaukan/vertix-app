enum AssetClass {
  accion,
  etf,
  bono,
  fijo,
  efectivo,
  cripto,
  otro,
}

extension AssetClassExtension on AssetClass {
  String get displayName {
    switch (this) {
      case AssetClass.accion:
        return 'Acción';
      case AssetClass.etf:
        return 'ETF';
      case AssetClass.bono:
        return 'Bono';
      case AssetClass.fijo:
        return 'Renta Fija';
      case AssetClass.efectivo:
        return 'Efectivo';
      case AssetClass.cripto:
        return 'Cripto';
      case AssetClass.otro:
        return 'Otro';
    }
  }
}
