import '../../../../core/network/api_client.dart';
import '../models/public_portfolios_model.dart';
import '../models/my_portfolio_model.dart';
import '../models/profile_model.dart';

abstract class PortfolioRemoteDataSource {
  Future<PublicPortfoliosModel> getPublicPortfolios();
  Future<MyPortfolioModel> getMyPortfolio();

  // เพิ่ม
  Future<MyPortfolioModel> getPublicPortfolioDetail(String profileId);

  Future<ProfileModel> updateProfile(ProfileModel profile);
}

class PortfolioRemoteDataSourceImpl implements PortfolioRemoteDataSource {
  final ApiClient client;

  PortfolioRemoteDataSourceImpl(this.client);

  @override
  Future<PublicPortfoliosModel> getPublicPortfolios() async {
    final res =
    await client.getPublic<Map<String, dynamic>>('/public/portfolios');
    return PublicPortfoliosModel.fromJson(res.data ?? {});
  }

  @override
  Future<MyPortfolioModel> getMyPortfolio() async {
    final res =
    await client.getAuthed<Map<String, dynamic>>('/me/portfolio');
    return MyPortfolioModel.fromJson(res.data ?? {});
  }

  @override
  Future<MyPortfolioModel> getPublicPortfolioDetail(String profileId) async {
    final res = await client.getPublic<Map<String, dynamic>>(
      '/public/portfolios/$profileId',
    );
    return MyPortfolioModel.fromJson(res.data ?? {});
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    final res = await client.putAuthed<Map<String, dynamic>>(
      '/me/profile',
      profile.toJson(),
    );
    return ProfileModel.fromJson(res.data ?? {});
  }
}
