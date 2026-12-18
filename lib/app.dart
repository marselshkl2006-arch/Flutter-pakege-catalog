import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/network/dio_client.dart';
import 'common/settings/settings_storage.dart';
import 'features/crates/data/api/crates_api.dart';
import 'features/crates/data/data_sources/network_crates_data_source.dart';
import 'features/crates/data/local_data_source/local_crates_data_source.dart';
import 'features/crates/data/repositories/network_crates_repository.dart';
import 'features/crates/domain/repositories/crates_repository.dart';
import 'features/crates/presentation/cubit/favorites_cubit.dart';
import 'features/favorites/data/repositories/favorites_repository_impl.dart';
import 'features/favorites/domain/repositories/favorites_repository.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'l10n/app_localizations.dart';
import 'common/navigation/app_router.dart';

class CratesCatalogApp extends StatelessWidget {
  final String initialTheme;
  final String initialLanguage;
  const CratesCatalogApp({
    super.key,
    required this.initialTheme,
    required this.initialLanguage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CratesRepository>(
          create: (context) {
            final dio = createDioClient();
            final api = CratesApi(dio);
            final network = NetworkCratesDataSource(api);
            final local = LocalCratesDataSource();
            return NetworkCratesRepository(network, local);
          },
        ),
        RepositoryProvider<LocalCratesDataSource>(
          create: (context) => LocalCratesDataSource(),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (context) =>
              FavoritesRepositoryImpl(context.read<LocalCratesDataSource>()),
        ),
        RepositoryProvider<SettingsStorage>(
          create: (context) => SettingsStorage(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsCubit>(
            create: (context) => SettingsCubit(
              storage: context.read<SettingsStorage>(),
              initialTheme: initialTheme,
              initialLanguage: initialLanguage,
            ),
          ),
          BlocProvider<FavoritesCubit>(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>()),
          ),
        ],
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) {
            return MaterialApp.router(
              title: 'Crates Catalog',
              debugShowCheckedModeBanner: false,
              routerConfig: appRouter,
              locale: settings.locale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData(
                useMaterial3: true,
                colorSchemeSeed: Colors.blue,
                brightness: Brightness.light,
              ),
              darkTheme: ThemeData(
                useMaterial3: true,
                colorSchemeSeed: Colors.blue,
                brightness: Brightness.dark,
              ),
              themeMode: settings.themeMode,
            );
          },
        ),
      ),
    );
  }
}
