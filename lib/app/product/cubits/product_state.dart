import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:equatable/equatable.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductFailed extends ProductState {}

class ProductListLoaded extends ProductState {
  final ProductPaginationModel data;

  const ProductListLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ProductDetailLoaded extends ProductState {
  final ProductModel data;

  const ProductDetailLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ProductSubCategoryLoaded extends ProductState {
  final List<ProductSubCategory> data;

  const ProductSubCategoryLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}
