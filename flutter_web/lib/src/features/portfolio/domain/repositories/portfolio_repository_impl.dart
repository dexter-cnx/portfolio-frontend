import '../../data/datasources/portfolio_remote_data_source.dart';
import '../../data/models/my_portfolio_model.dart';
import '../../data/models/profile_model.dart';
import '../../data/models/public_portfolios_model.dart';
import '../../domain/entities/my_portfolio.dart';
import '../../domain/entities/profile.dart';
import '../../domain/entities/public_portfolios.dart';
import '../../domain/repositories/portfolio_repository.dart';


class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioRemoteDataSource remote;

  PortfolioRepositoryImpl(this.remote);

  @override
  Future<PublicPortfolios> getPublicPortfolios() async {
    final PublicPortfoliosModel model = await remote.getPublicPortfolios();
    return model;
  }

  @override
  Future<MyPortfolio> getMyPortfolio() async {
    final MyPortfolioModel model = await remote.getMyPortfolio();
    return model;
  }

  @override
  Future<MyPortfolio> getPublicPortfolioDetail(String profileId) async {
    final MyPortfolioModel model =
    await remote.getPublicPortfolioDetail(profileId);
    return model;
  }

  @override
  Future<Profile> updateProfile(Profile profile) async {
    final model = ProfileModel.fromEntity(profile);
    final updated = await remote.updateProfile(model);
    return updated;
  }
}
