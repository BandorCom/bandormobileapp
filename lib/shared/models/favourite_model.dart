import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';

class FavouritePaginationModel {
  late int page;
  late int finalPage;
  List<FavouriteModel> data = [];

  FavouritePaginationModel(
      {required this.page, required this.finalPage, required this.data});
}

class FavouriteModel {
  late String id;
  ProductModel? data;
  SparepartModel? dataSparepart;
  late String favouriteId;
  late String favouriteType;
  late String createdAt;
  late String updatedAt;

  FavouriteModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    favouriteId = jsonMap['favorited_id'];
    favouriteType = jsonMap['favorited_type'];
    if (favouriteType.toLowerCase().contains('sparepart')) {
      dataSparepart = SparepartModel.fromJson(jsonMap['favorited_item']);
    } else {
      data = ProductModel.fromJson(jsonMap['favorited_item']);
    }
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
  }
}
