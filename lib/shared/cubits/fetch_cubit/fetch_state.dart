import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/models/bank_model.dart';
import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/models/courier_model.dart';
import 'package:bandar_motor/shared/models/favourite_model.dart';
import 'package:bandar_motor/shared/models/menu_category_model.dart';
import 'package:bandar_motor/shared/models/merk_model.dart';
import 'package:bandar_motor/shared/models/order_count_model.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/models/type_model.dart';
import 'package:equatable/equatable.dart';

abstract class FetchState extends Equatable {
  const FetchState();

  @override
  List<Object> get props => [];
}

class FetchInitial extends FetchState {}

class FetchLoading extends FetchState {}

class FetchFailed extends FetchState {}

class MenuCategoryLoaded extends FetchState {
  final List<MenuCategory> data;

  const MenuCategoryLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class FavouriteListLoaded extends FetchState {
  final FavouritePaginationModel data;

  const FavouriteListLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ProvinceLoaded extends FetchState {
  final Map<String, dynamic> data;

  const ProvinceLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class CityLoaded extends FetchState {
  final Map<String, dynamic> data;

  const CityLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class DistrictLoaded extends FetchState {
  final Map<String, dynamic> data;

  const DistrictLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class VillageLoaded extends FetchState {
  final Map<String, dynamic> data;

  const VillageLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class LikeStatusProductLoaded extends FetchState {
  final bool data;

  const LikeStatusProductLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class MerkLoaded extends FetchState {
  final List<MerkModel> data;

  const MerkLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class TypeModelLoaded extends FetchState {
  final List<TypeModel> data;

  const TypeModelLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ColorLoaded extends FetchState {
  final List<ColorModel> data;

  const ColorLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class BankDataLoaded extends FetchState {
  final BankModel? data;

  const BankDataLoaded(
    this.data,
  );
}

class AddressListLoaded extends FetchState {
  final AddressModel? origin;
  final List<AddressModel> destination;

  const AddressListLoaded(this.destination, this.origin);
}

class CourierDataLoaded extends FetchState {
  final List<CourierGroupingModel> data;

  const CourierDataLoaded(
    this.data,
  );
}

class OrderDataLoaded extends FetchState {
  final OrderPaginationModel data;

  const OrderDataLoaded(this.data);
}

class SellerOrderLoaded extends FetchState {
  final List<OrderModel> data;

  const SellerOrderLoaded(this.data);
}

class OrderDetailLoaded extends FetchState {
  final OrderModel data;

  const OrderDetailLoaded(this.data);
}

class BalanceLoaded extends FetchState {
  final double data;

  const BalanceLoaded(this.data);
}

class AddressSearchLoaded extends FetchState {
  final List<AddressSearchModel> data;

  const AddressSearchLoaded(this.data);
}

class OrderCountLoaded extends FetchState {
  final OrderCountModel data;

  const OrderCountLoaded(this.data);
}
