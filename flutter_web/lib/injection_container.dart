import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';

import 'src/core/network/api_client.dart';
import 'src/core/usecase/usecase.dart';

// Auth
import 'src/features/auth/data/datasources/auth_remote_data_source.dart';
import 'src/features/auth/data/repositories/auth_repository_impl.dart';
import 'src/features/auth/domain/repositories/auth_repository.dart';
import 'src/features/auth/domain/usecases/get_current_user.dart';
import 'src/features/auth/domain/usecases/login.dart';
import 'src/features/auth/domain/usecases/logout.dart';
import 'src/features/auth/domain/usecases/register.dart';
import 'src/features/auth/presentation/controllers/auth_controller.dart';

// Portfolio
import 'src/features/portfolio/data/datasources/portfolio_remote_data_source.dart';
import 'src/features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'src/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'src/features/portfolio/domain/usecases/get_my_portfolio.dart';
import 'src/features/portfolio/domain/usecases/get_public_portfolios.dart';
import 'src/features/portfolio/domain/usecases/update_profile.dart';
import 'src/features/portfolio/domain/usecases/get_public_portfolio_detail.dart';
import 'src/features/portfolio/presentation/controllers/dashboard_controller.dart';

final sl = GetIt.instance;

Future<void> initInjection() async {
  // Core
  sl.registerLazySingleton<ApiClient>(
        () => ApiClient(dotenv.env['API_URL'] ?? 'http://localhost:3000/api'),
  );

  // Auth feature
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );
  sl.registerLazySingleton<Login>(() => Login(sl<AuthRepository>()));
  sl.registerLazySingleton<Register>(() => Register(sl<AuthRepository>()));
  sl.registerLazySingleton<GetCurrentUser>(
        () => GetCurrentUser(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<Logout>(() => Logout(sl<AuthRepository>()));
  sl.registerFactory<AuthController>(
        () => AuthController(
      loginUseCase: sl<Login>(),
      registerUseCase: sl<Register>(),
      getCurrentUserUseCase: sl<GetCurrentUser>(),
      logoutUseCase: sl<Logout>(),
    ),
  );

  // Portfolio feature
  sl.registerLazySingleton<PortfolioRemoteDataSource>(
        () => PortfolioRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<PortfolioRepository>(
        () => PortfolioRepositoryImpl(sl<PortfolioRemoteDataSource>()),
  );
  sl.registerLazySingleton<GetPublicPortfolios>(
        () => GetPublicPortfolios(sl<PortfolioRepository>()),
  );
  sl.registerLazySingleton<GetMyPortfolio>(
        () => GetMyPortfolio(sl<PortfolioRepository>()),
  );
  sl.registerLazySingleton<UpdateProfile>(
        () => UpdateProfile(sl<PortfolioRepository>()),
  );
  sl.registerFactory<DashboardController>(
        () => DashboardController(
      getMyPortfolioUsecase: sl<GetMyPortfolio>(),
      updateProfileUsecase: sl<UpdateProfile>(),
    ),
  );
  sl.registerLazySingleton<GetPublicPortfolioDetail>(
        () => GetPublicPortfolioDetail(sl<PortfolioRepository>()),
  );
}
