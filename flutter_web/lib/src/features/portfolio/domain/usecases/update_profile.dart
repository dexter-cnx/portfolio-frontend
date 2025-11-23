import '../../../../core/usecase/usecase.dart';
import '../entities/profile.dart';
import '../repositories/portfolio_repository.dart';

class UpdateProfile extends UseCase<Profile, Profile> {
  final PortfolioRepository repository;

  UpdateProfile(this.repository);

  @override
  Future<Profile> call(Profile params) {
    return repository.updateProfile(params);
  }
}
