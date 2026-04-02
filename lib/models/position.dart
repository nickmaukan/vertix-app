import 'asset_class.dart';

class Position {
  final String id;
  final String ticker;
  final String name;
  final AssetClass assetClass;
  final int shares;
  final double currentPrice;
  final double costBasis; // Precio promedio de compra

  Position({
    required this.id,
    required this.ticker,
    required this.name,
    required this.assetClass,
    required this.shares,
    required this.currentPrice,
    required this.costBasis,
  });

  double get totalValue => shares * currentPrice;
  double get totalCost => shares * costBasis;
  double get returnAmount => totalValue - totalCost;
  double get returnPct => totalCost > 0 ? (returnAmount / totalCost) * 100 : 0;
  bool get isPositive => returnAmount >= 0;
  bool get isNew {
    // Para MVP, todas son "no nuevas" ya que no tenemos fecha de compra
    return false;
  }

  // Mock factory
  factory Position.mock({
    required String ticker,
    required String name,
    required int shares,
    required double currentPrice,
    required double costBasis,
    AssetClass assetClass = AssetClass.etf,
  }) {
    return Position(
      id: ticker.toLowerCase(),
      ticker: ticker,
      name: name,
      assetClass: assetClass,
      shares: shares,
      currentPrice: currentPrice,
      costBasis: costBasis,
    );
  }
}
