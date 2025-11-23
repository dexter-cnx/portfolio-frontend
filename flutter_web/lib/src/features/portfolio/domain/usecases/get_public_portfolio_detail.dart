import '../../../../core/usecase/usecase.dart';
import '../entities/my_portfolio.dart';
import '../repositories/portfolio_repository.dart';

class GetPublicPortfolioDetail extends UseCase<MyPortfolio, String> {
  final PortfolioRepository repository;

  GetPublicPortfolioDetail(this.repository);

  @override
  Future<MyPortfolio> call(String params) {
    return repository.getPublicPortfolioDetail(params);
  }
}
