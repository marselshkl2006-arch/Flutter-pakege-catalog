import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/detail_cubit.dart';
import '../cubit/detail_state.dart';

class DetailScreen extends StatelessWidget {
  final String id;
  const DetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.detailsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<DetailCubit, DetailState>(
        builder: (context, state) {
          if (state is DetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is DetailError) {
            return Center(
                child: Text(state.message,
                    style: TextStyle(color: theme.colorScheme.error)));
          }
          if (state is DetailLoaded) {
            final crate = state.crate;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(crate.id,
                      style: theme.textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Версия: ${crate.version}',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Text(crate.description, style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text('Загрузок: ${crate.downloads}',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.link),
                    onPressed: () {
                      // Исправленный переход на связанную запись, чтобы не было "Related to Related to..."
                      context.push('/details/${crate.id}_related');
                    },
                    label: const Text('Связанная запись'),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
