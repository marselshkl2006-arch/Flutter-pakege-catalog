import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/crates/domain/repositories/crates_repository.dart';
import '../../features/crates/presentation/cubit/detail_cubit.dart';
import '../../features/crates/presentation/cubit/list_cubit.dart';
import '../../features/crates/presentation/views/detail_screen.dart';
import '../../features/crates/presentation/views/list_screen.dart';
import '../../features/crates/presentation/views/favorites_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 840;
            if (isWide) {
              return Row(
                children: [
                  SizedBox(
                    width: 400,
                    child: BlocProvider(
                      create: (context) =>
                          ListCubit(context.read<CratesRepository>()),
                      child: const ListScreen(),
                    ),
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(
                    // Если открыт корень '/', показываем заглушку. Иначе — дочерний экран.
                    child: state.uri.path == '/'
                        ? const Center(
                            child: Text('Выберите крейт из списка слева',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.grey)))
                        : child,
                  ),
                ],
              );
            }
            return child;
          },
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => BlocProvider(
            create: (context) => ListCubit(context.read<CratesRepository>()),
            child: const ListScreen(),
          ),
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
      ],
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
  ],
);
