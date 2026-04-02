import 'asset_class.dart';
import 'position.dart';
import 'recommendation.dart';
import 'profile_type.dart';

class Portfolio {
  final String clientName;
  final double totalValue;
  final double returnPct;
  final double returnAmount;
  final DateTime lastUpdated;
  final List<Position> positions;
  final List<Recommendation> recommendations;
  final DateTime nextRevision;
  final ProfileType profile;

  Portfolio({
    required this.clientName,
    required this.totalValue,
    required this.returnPct,
    required this.returnAmount,
    required this.lastUpdated,
    required this.positions,
    required this.recommendations,
    required this.nextRevision,
    required this.profile,
  });

  bool get isPositive => returnAmount >= 0;

  String get lastUpdatedText {
    final diff = DateTime.now().difference(lastUpdated);
    if (diff.inMinutes < 60) {
      return 'Hace ${diff.inMinutes} min';
    } else if (diff.inHours < 24) {
      return 'Hace ${diff.inHours} hora${diff.inHours > 1 ? 's' : ''}';
    } else {
      return 'Hace ${diff.inDays} día${diff.inDays > 1 ? 's' : ''}';
    }
  }

  String get nextRevisionText {
    final diff = nextRevision.difference(DateTime.now());
    if (diff.inDays == 0) {
      return 'Hoy';
    } else if (diff.inDays == 1) {
      return 'Mañana';
    } else if (diff.inDays < 7) {
      return 'En ${diff.inDays} días';
    } else if (diff.inDays < 30) {
      return 'En ${(diff.inDays / 7).floor()} semana${diff.inDays >= 14 ? 's' : ''}';
    } else {
      return 'En ${(diff.inDays / 30).floor()} mes${diff.inDays >= 60 ? 'es' : ''}';
    }
  }

  Map<String, double> get allocationMap {
    final map = <String, double>{};
    for (final pos in positions) {
      map[pos.ticker] = totalValue > 0 ? (pos.totalValue / totalValue) * 100 : 0;
    }
    return map;
  }

  // Mock data
  static Portfolio mock() {
    final positions = [
      Position.mock(
        ticker: 'VTI',
        name: 'Vanguard Total Stock Market',
        shares: 50,
        currentPrice: 245.0,
        costBasis: 220.0,
        assetClass: AssetClass.etf,
      ),
      Position.mock(
        ticker: 'BND',
        name: 'Vanguard Total Bond Market',
        shares: 30,
        currentPrice: 72.0,
        costBasis: 70.0,
        assetClass: AssetClass.bono,
      ),
      Position.mock(
        ticker: 'VXUS',
        name: 'Vanguard Total International',
        shares: 25,
        currentPrice: 58.0,
        costBasis: 52.0,
        assetClass: AssetClass.etf,
      ),
    ];

    final recommendations = [
      Recommendation.mock(
        text: 'Revisar VXUS - lleva 3 semanas sin rebalanceo',
        date: DateTime.now().subtract(const Duration(days: 3)),
        type: RecommendationType.rebalancear,
        status: RecommendationStatus.pendiente,
      ),
      Recommendation.mock(
        text: 'Considerar agregar 5% a BND',
        date: DateTime.now().subtract(const Duration(days: 7)),
        type: RecommendationType.comprar,
        status: RecommendationStatus.pendiente,
      ),
    ];

    return Portfolio(
      clientName: 'Cliente Demo',
      totalValue: 24500.00,
      returnPct: 5.3,
      returnAmount: 1240.00,
      lastUpdated: DateTime.now().subtract(const Duration(minutes: 45)),
      positions: positions,
      recommendations: recommendations,
      nextRevision: DateTime.now().add(const Duration(days: 15)),
      profile: ProfileType.equilibrado,
    );
  }
}
