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
      final crates = await repository.getCrates(query: _currentQuery, page: _currentPage);
      emit(ListLoaded(crates, hasMore: crates.isNotEmpty));
    } on LoadException catch (e) {
      emit(ListError(e.message));
    } catch (e) {
      emit(const ListError('Неизвестная ошибка'));
    }
  }

  Future<void> loadNextPage() async {
    final currentState = state;
    if (currentState is ListLoaded && currentState.hasMore && !currentState.isLoadingMore) {
      emit(ListLoaded(currentState.crates, isLoadingMore: true));
      
      try {
        _currentPage++;
        final newCrates = await repository.getCrates(query: _currentQuery, page: _currentPage);
        emit(ListLoaded(
          [...currentState.crates, ...newCrates], 
          hasMore: newCrates.isNotEmpty,
        ));
      } on LoadException catch (e) {
        // Если ошибка при пагинации, просто оставляем старый список и показываем кнопку или снекбар
        emit(ListLoaded(currentState.crates, hasMore: false));
      }
    }
  }
}
