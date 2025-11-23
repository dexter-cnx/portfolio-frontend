import '../../domain/entities/my_portfolio.dart';

enum DashboardStatus { initial, loading, loaded, error }

class DashboardState {
  final DashboardStatus status;
  final MyPortfolio? data;
  final String? error;

  const DashboardState({
    this.status = DashboardStatus.initial,
    this.data,
    this.error,
  });

  DashboardState copyWith({
    DashboardStatus? status,
    MyPortfolio? data,
    String? error,
  }) {
    return DashboardState(
      status: status ?? this.status,
      data: data ?? this.data,
      error: error,
    );
  }
}
