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
      // Распаковываем Record на две переменные
      final (crates, isFromCache) =
          await repository.getCrates(query: _currentQuery, page: _currentPage);
      emit(ListLoaded(crates,
          hasMore: crates.isNotEmpty, isFromCache: isFromCache));
    } on LoadException catch (e) {
      emit(ListError(e.message));
    } catch (e) {
      emit(const ListError('Неизвестная ошибка'));
    }
  }

  Future<void> loadNextPage() async {
    final currentState = state;
    if (currentState is ListLoaded &&
        currentState.hasMore &&
        !currentState.isLoadingMore) {
      emit(ListLoaded(currentState.crates,
          isLoadingMore: true, isFromCache: currentState.isFromCache));
      try {
        _currentPage++;
        // Распаковываем Record (второе значение нам тут не важно, ставим прочерк)
        final (newCrates, _) = await repository.getCrates(
            query: _currentQuery, page: _currentPage);
        emit(ListLoaded([...currentState.crates, ...newCrates],
            hasMore: newCrates.isNotEmpty, isFromCache: false));
      } catch (e) {
        emit(ListLoaded(currentState.crates,
            hasMore: false, isFromCache: currentState.isFromCache));
      }
    }
  }
}
