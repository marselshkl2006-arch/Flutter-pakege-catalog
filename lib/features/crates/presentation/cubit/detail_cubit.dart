import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../../domain/repositories/crates_repository.dart';
import 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  final CratesRepository repository;

  DetailCubit(this.repository) : super(DetailLoading());

  Future<void> loadCrate(String id) async {
    emit(DetailLoading());
    try {
      final crate = await repository.getCrateById(id);
      emit(DetailLoaded(crate));
    } on LoadException catch (e) {
      emit(DetailError(e.message));
    } catch (e) {
      emit(const DetailError('Неизвестная ошибка'));
    }
  }
}
