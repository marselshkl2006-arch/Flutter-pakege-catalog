import 'package:equatable/equatable.dart';
import '../../domain/models/crate.dart';

abstract class ListState extends Equatable {
  const ListState();
  @override
  List<Object> get props => [];
}

class ListLoading extends ListState {}

class ListError extends ListState {
  final String message;
  const ListError(this.message);
  @override
  List<Object> get props => [message];
}

class ListLoaded extends ListState {
  final List<Crate> crates;
  final bool isLoadingMore;
  final bool hasMore;
  final bool isFromCache;

  const ListLoaded(this.crates,
      {this.isLoadingMore = false,
      this.hasMore = true,
      this.isFromCache = false});

  @override
  List<Object> get props => [crates, isLoadingMore, hasMore, isFromCache];
}
