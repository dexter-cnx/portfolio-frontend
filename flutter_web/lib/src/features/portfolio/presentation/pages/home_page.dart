import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app_routes.dart';
import '../../../../../injection_container.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/state/auth_state.dart';
import '../../domain/entities/public_portfolios.dart';
import '../../domain/usecases/get_public_portfolios.dart';
import '../widgets/featured_portfolio_card.dart';
import '../widgets/portfolio_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<PublicPortfolios> _loadPublic() {
    final usecase = sl<GetPublicPortfolios>();
    return usecase(const NoParams());
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthController>(
      create: (_) => sl<AuthController>()..init(),
      child: Consumer<AuthController>(
        builder: (context, authCtrl, _) {
          final authState = authCtrl.state;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Portfolio Gallery'),
              actions: [
                if (authState.status != AuthStatus.authenticated)
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.auth);
                    },
                    child: const Text('Login / Register'),
                  )
                else ...[
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.dashboard);
                    },
                    child: const Text('Dashboard'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () async {
                      await authCtrl.logout();
                    },
                  ),
                ]
              ],
            ),
            body: FutureBuilder<PublicPortfolios>(
              future: _loadPublic(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error: ${snapshot.error}'),
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                }

                final data = snapshot.data!;

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.featured.isNotEmpty)
                        SizedBox(
                          height: 260,
                          child: PageView.builder(
                            itemCount: data.featured.length,
                            itemBuilder: (context, index) {
                              final p = data.featured[index];
                              return Row(
                                children: data.featured
                                    .map(
                                      (p) => Expanded(
                                    child: FeaturedPortfolioCard(
                                      profile: p,
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AppRoutes.publicDetail,
                                          arguments: p.id,
                                        );
                                      },
                                    ),
                                  ),
                                )
                                    .toList(),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 16),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          'All Portfolios',
                          style:
                              Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: data.list.length,
                        itemBuilder: (context, index) {
                          final p = data.list[index];
                          return PortfolioCard(
                            profile: p,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.publicDetail,
                                arguments: p.id,
                              );
                            },
                          );
                        },
                      )
                      // Padding(
                      //   padding:
                      //       const EdgeInsets.symmetric(horizontal: 16.0),
                      //   child: Wrap(
                      //     spacing: 16,
                      //     runSpacing: 16,
                      //     children: data.list
                      //         .map(
                      //           (p) => SizedBox(
                      //             width: 260,
                      //             child: PortfolioCard(profile: p),
                      //           ),
                      //         )
                      //         .toList(),
                      //   ),
                      // ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
