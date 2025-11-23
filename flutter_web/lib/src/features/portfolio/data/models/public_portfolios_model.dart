import '../../domain/entities/profile.dart';
import '../../domain/entities/public_portfolios.dart';
import 'profile_model.dart';

class PublicPortfoliosModel extends PublicPortfolios {
  const PublicPortfoliosModel({
    required super.featured,
    required super.list,
  });

  factory PublicPortfoliosModel.fromJson(Map<String, dynamic> json) {
    return PublicPortfoliosModel(
      featured: (json['featured'] as List<dynamic>)
          .map((e) => ProfileModel.fromJson(e))
          .toList(),
      list: (json['list'] as List<dynamic>)
          .map((e) => ProfileModel.fromJson(e))
          .toList(),
    );
  }
}
