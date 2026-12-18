import 'package:equatable/equatable.dart';
import '../../../../common/exceptions/load_exception.dart';
import '../../domain/models/crate.dart';

abstract class DetailState extends Equatable {
  const DetailState();
  @override
  List<Object?> get props => [];
}

class DetailLoading extends DetailState {}

class DetailError extends DetailState {
  final LoadException exception;
  const DetailError(this.exception);
  @override
  List<Object?> get props => [exception];
}

class DetailLoaded extends DetailState {
  final Crate crate;
  const DetailLoaded(this.crate);
  @override
  List<Object?> get props => [crate];
}
