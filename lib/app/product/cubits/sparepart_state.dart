import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:equatable/equatable.dart';

abstract class SparepartState extends Equatable {
  const SparepartState();

  @override
  List<Object> get props => [];
}

class SparepartInitial extends SparepartState {}

class SparepartLoading extends SparepartState {}

class SparepartFailed extends SparepartState {}

class SparepartLoaded extends SparepartState {
  final SparepartPaginationModel data;

  const SparepartLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class SparepartDetailLoaded extends SparepartState {
  final SparepartModel data;

  const SparepartDetailLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}
