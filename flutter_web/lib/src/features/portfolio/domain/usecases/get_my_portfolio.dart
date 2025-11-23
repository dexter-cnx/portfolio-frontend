import '../../../../core/usecase/usecase.dart';
import '../entities/my_portfolio.dart';
import '../repositories/portfolio_repository.dart';

class GetMyPortfolio extends UseCase<MyPortfolio, NoParams> {
  final PortfolioRepository repository;

  GetMyPortfolio(this.repository);

  @override
  Future<MyPortfolio> call(NoParams params) {
    return repository.getMyPortfolio();
  }
}
