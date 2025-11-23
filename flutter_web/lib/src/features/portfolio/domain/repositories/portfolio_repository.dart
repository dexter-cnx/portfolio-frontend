import '../entities/my_portfolio.dart';
import '../entities/profile.dart';
import '../entities/public_portfolios.dart';

abstract class PortfolioRepository {
  Future<PublicPortfolios> getPublicPortfolios();
  Future<MyPortfolio> getMyPortfolio();
  Future<Profile> updateProfile(Profile profile);

  Future<MyPortfolio> getPublicPortfolioDetail(String profileId);
}
