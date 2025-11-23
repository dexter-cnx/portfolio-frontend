import 'package:flutter/foundation.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/my_portfolio.dart';
import '../../domain/entities/profile.dart';
import '../../domain/usecases/get_my_portfolio.dart';
import '../../domain/usecases/update_profile.dart';
import '../state/dashboard_state.dart';

class DashboardController extends ChangeNotifier {
  final GetMyPortfolio getMyPortfolioUsecase;
  final UpdateProfile updateProfileUsecase;

  DashboardState _state = const DashboardState();
  DashboardState get state => _state;

  DashboardController({
    required this.getMyPortfolioUsecase,
    required this.updateProfileUsecase,
  });

  Future<void> load() async {
    _state = _state.copyWith(status: DashboardStatus.loading);
    notifyListeners();

    try {
      final MyPortfolio data = await getMyPortfolioUsecase(const NoParams());
      _state = _state.copyWith(
        status: DashboardStatus.loaded,
        data: data,
        error: null,
      );
    } catch (e) {
      _state = _state.copyWith(
        status: DashboardStatus.error,
        error: e.toString(),
      );
    }
    notifyListeners();
  }

  Future<void> updateProfile(Profile profile) async {
    try {
      final updated = await updateProfileUsecase(profile);
      final current = _state.data;
      if (current != null) {
        final newData = current.copyWith(profile: updated);
        _state = _state.copyWith(data: newData);
        notifyListeners();
      }
    } catch (e) {
      // handle error if needed
    }
  }
}
