import 'package:equatable/equatable.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../../domain/models/crate.dart';

abstract class ListState extends Equatable {
  const ListState();
  @override
  List<Object?> get props => [];
}

class ListLoading extends ListState {}

class ListError extends ListState {
  final LoadException exception;
  const ListError(this.exception);
  @override
  List<Object?> get props => [exception];
}

class ListLoaded extends ListState {
  final List<Crate> crates;
  final bool isLoadingMore;
  final bool hasMore;
  final LoadException? paginationError;

  const ListLoaded(this.crates, {this.isLoadingMore = false, this.hasMore = true, this.paginationError});

  @override
  List<Object?> get props => [crates, isLoadingMore, hasMore, paginationError];
}
