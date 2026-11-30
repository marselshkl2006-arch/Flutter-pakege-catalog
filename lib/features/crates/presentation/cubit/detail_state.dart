import 'package:equatable/equatable.dart';
import '../../domain/models/crate.dart';

abstract class DetailState extends Equatable {
  const DetailState();
  @override
  List<Object> get props => [];
}

class DetailLoading extends DetailState {}

class DetailError extends DetailState {
  final String message;
  const DetailError(this.message);
  @override
  List<Object> get props => [message];
}

class DetailLoaded extends DetailState {
  final Crate crate;
  const DetailLoaded(this.crate);
  @override
  List<Object> get props => [crate];
}
