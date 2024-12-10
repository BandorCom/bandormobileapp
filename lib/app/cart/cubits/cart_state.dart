import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:equatable/equatable.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartFailed extends CartState {}

class CartLoaded extends CartState {
  final List<CartGroupingModel> data;

  const CartLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}
