import '../../../../core/usecase/usecase.dart';
import '../entities/public_portfolios.dart';
import '../repositories/portfolio_repository.dart';

class GetPublicPortfolios extends UseCase<PublicPortfolios, NoParams> {
  final PortfolioRepository repository;

  GetPublicPortfolios(this.repository);

  @override
  Future<PublicPortfolios> call(NoParams params) {
    return repository.getPublicPortfolios();
  }
}
