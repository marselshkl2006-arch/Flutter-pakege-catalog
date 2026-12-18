import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../features/crates/domain/repositories/crates_repository.dart';
import '../../features/crates/presentation/cubit/detail_cubit.dart';
import '../../features/crates/presentation/cubit/list_cubit.dart';
import '../../features/crates/presentation/views/detail_screen.dart';
import '../../features/crates/presentation/views/favorites_screen.dart';
import '../../features/crates/presentation/views/list_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return BlocProvider<ListCubit>(
          create: (context) => ListCubit(context.read<CratesRepository>()),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 840;
              if (isWide) {
                return Row(
                  children: [
                    const SizedBox(width: 400, child: ListScreen()),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: state.uri.path == '/'
                          ? Scaffold(
                              body: Center(
                                child: Text(
                                  AppLocalizations.of(context).selectCrate,
                                ),
                              ),
                            )
                          : child,
                    ),
                  ],
                );
              }
              return child;
            },
          ),
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const ListScreen(),
        ),
        GoRoute(
          path: '/details/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return BlocProvider(
              create: (context) =>
                  DetailCubit(context.read<CratesRepository>())..loadCrate(id),
              child: DetailScreen(id: id),
            );
          },
        ),
        GoRoute(
          path: '/favorites',
          builder: (context, state) => const FavoritesScreen(),
        ),
      ],
    ),
  ],
);
