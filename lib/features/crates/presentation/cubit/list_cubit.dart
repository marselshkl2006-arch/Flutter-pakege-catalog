import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../../domain/repositories/crates_repository.dart';
import 'list_state.dart';

class ListCubit extends Cubit<ListState> {
  final CratesRepository repository;
  int _currentPage = 1;
  String _currentQuery = '';

  ListCubit(this.repository) : super(ListLoading()) {
    loadCrates();
  }

  Future<void> loadCrates({String query = ''}) async {
    _currentQuery = query;
    _currentPage = 1;
    emit(ListLoading());
    try {
      final (crates, isFromCache) =
          await repository.getCrates(query: query, page: 1);
      if (isClosed) return;
      if (query != _currentQuery) return;
      emit(ListLoaded(crates,
          hasMore: crates.isNotEmpty, isFromCache: isFromCache));
    } on LoadException catch (e) {
      if (isClosed) return;
      if (query != _currentQuery) return;
      emit(ListError(e));
    }
  }

  Future<void> loadNextPage() async {
    final currentState = state;
    if (currentState is ListLoaded &&
        currentState.hasMore &&
        !currentState.isLoadingMore) {
      emit(ListLoaded(currentState.crates,
          isLoadingMore: true,
          hasMore: currentState.hasMore,
          isFromCache: currentState.isFromCache));
      try {
        _currentPage++;
        final (newCrates, _) = await repository.getCrates(
            query: _currentQuery, page: _currentPage);
        if (isClosed) return;
        emit(ListLoaded([...currentState.crates, ...newCrates],
            hasMore: newCrates.isNotEmpty));
      } on LoadException catch (e) {
        if (isClosed) return;
        emit(
            ListLoaded(currentState.crates, hasMore: true, paginationError: e));
      }
    }
  }
}
