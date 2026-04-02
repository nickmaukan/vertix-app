import 'package:flutter/foundation.dart';
import '../models/portfolio.dart';
import '../models/position.dart';
import '../models/recommendation.dart';
import '../models/profile_type.dart';

enum PortfolioState { initial, loading, loaded, error }

class PortfolioProvider with ChangeNotifier {
  PortfolioState _state = PortfolioState.initial;
  Portfolio? _portfolio;
  String? _errorMessage;
  List<Position> _allPositions = [];

  PortfolioState get state => _state;
  Portfolio? get portfolio => _portfolio;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == PortfolioState.loading;
  bool get hasError => _state == PortfolioState.error;
  bool get hasData => _portfolio != null;

  int get pendingRecommendationsCount {
    if (_portfolio == null) return 0;
    return _portfolio!.recommendations
        .where((r) => r.status == RecommendationStatus.pendiente)
        .length;
  }

  List<Position> get topPositions {
    if (_portfolio == null) return [];
    final sorted = List<Position>.from(_portfolio!.positions)
      ..sort((a, b) => b.totalValue.compareTo(a.totalValue));
    return sorted.take(4).toList();
  }

  Future<void> loadPortfolio() async {
    _state = PortfolioState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 800));

      // Load mock data
      _portfolio = Portfolio.mock();
      _allPositions = _portfolio!.positions;
      _state = PortfolioState.loaded;
    } catch (e) {
      _state = PortfolioState.error;
      _errorMessage = 'No se pudo cargar el portafolio. Intenta de nuevo.';
    }

    notifyListeners();
  }

  Future<void> refresh() async {
    await loadPortfolio();
  }

  void markRecommendationComplete(String recommendationId) {
    if (_portfolio == null) return;

    final updatedRecommendations = _portfolio!.recommendations.map((r) {
      if (r.id == recommendationId) {
        return Recommendation(
          id: r.id,
          coachName: r.coachName,
          type: r.type,
          status: RecommendationStatus.completada,
          text: r.text,
          date: r.date,
          expiresAt: r.expiresAt,
        );
      }
      return r;
    }).toList();

    _portfolio = Portfolio(
      clientName: _portfolio!.clientName,
      totalValue: _portfolio!.totalValue,
      returnPct: _portfolio!.returnPct,
      returnAmount: _portfolio!.returnAmount,
      lastUpdated: _portfolio!.lastUpdated,
      positions: _portfolio!.positions,
      recommendations: updatedRecommendations,
      nextRevision: _portfolio!.nextRevision,
      profile: _portfolio!.profile,
    );

    notifyListeners();
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Buenos días';
    } else if (hour < 18) {
      return 'Buenas tardes';
    } else {
      return 'Buenas noches';
    }
  }
}
