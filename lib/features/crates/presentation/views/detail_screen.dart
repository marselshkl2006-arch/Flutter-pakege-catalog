import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/exceptions/load_exception.dart';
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
          onPressed: () => context.pop(), // Возврат по стеку (работает благодаря push в списке)
        ),
      ),
      body: BlocBuilder<DetailCubit, DetailState>(
        builder: (context, state) {
          if (state is DetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state is DetailError) {
            // Определяем текст ошибки по её типу
            final errorText = switch (state.exception) {
              TimeoutLoadException() => l10n.error_timeout,
              NoConnectionLoadException() => l10n.error_no_connection,
              NotFoundLoadException() => l10n.error_not_found,
              ServerLoadException() => l10n.error_server,
              _ => l10n.error_unknown,
            };
            return Center(
              child: Text(errorText, style: TextStyle(color: theme.colorScheme.error, fontSize: 16)),
            );
          }
          
          if (state is DetailLoaded) {
            final crate = state.crate;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(crate.id, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('${l10n.version}: ${crate.version}', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Text(crate.description, style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text('${l10n.downloads}: ${crate.downloads}', style: theme.textTheme.bodyMedium),
                  // Кнопка "Связанная запись" удалена по требованию ревьюера (чтобы не было 404)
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
