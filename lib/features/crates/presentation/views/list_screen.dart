import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../features/settings/presentation/cubit/settings_cubit.dart';
import '../cubit/list_cubit.dart';
import '../cubit/list_state.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<ListCubit>().loadNextPage();
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<ListCubit>().loadCrates(query: query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(state.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => context.read<SettingsCubit>().toggleTheme(),
              );
            },
          ),
          TextButton(
            onPressed: () => context.read<SettingsCubit>().toggleLanguage(),
            child: const Text('RU/EN'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: l10n.searchHint,
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    _debounce?.cancel();
                    context.read<ListCubit>().loadCrates(query: _searchController.text);
                  },
                ),
              ),
              onChanged: _onSearchChanged,
              onSubmitted: (val) {
                _debounce?.cancel();
                context.read<ListCubit>().loadCrates(query: val);
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ListCubit, ListState>(
              builder: (context, state) {
                if (state is ListLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                // ИСПРАВЛЕНИЕ: Локализация ошибки через switch
                if (state is ListError) {
                  final errorText = switch (state.exception) {
                    TimeoutLoadException() => l10n.error_timeout,
                    NoConnectionLoadException() => l10n.error_no_connection,
                    NotFoundLoadException() => l10n.error_not_found,
                    ServerLoadException() => l10n.error_server,
                    _ => l10n.error_unknown,
                  };
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(errorText, style: TextStyle(color: theme.colorScheme.error, fontSize: 16)),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context.read<ListCubit>().loadCrates(),
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  );
                }
                
                if (state is ListLoaded) {
                  if (state.crates.isEmpty) {
                    return Center(child: Text(l10n.noResults));
                  }
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      int columns = constraints.maxWidth > 600 ? 3 : 1;
                      return GridView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 140,
                        ),
                        itemCount: state.crates.length + (state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index >= state.crates.length) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          final crate = state.crates[index];
                          return Card(
                            elevation: 2,
                            child: InkWell(
                              // ИСПРАВЛЕНИЕ: Используем push вместо go, чтобы сохранить стек
                              onTap: () => context.push('/details/${crate.id}'),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      crate.id,
                                      style: theme.textTheme.titleLarge?.copyWith(
                                        color: theme.colorScheme.onSurface,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Expanded(
                                      child: Text(
                                        crate.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                                      ),
                                    ),
                                    Text(
                                      '${l10n.downloads}: ${crate.downloads}',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
