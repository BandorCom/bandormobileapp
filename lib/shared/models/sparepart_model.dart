import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/models/user_model.dart';

class SparepartPaginationModel {
  List<SparepartModel> data = [];
  late int page;
  late int lastPage;

  SparepartPaginationModel(
      {required this.data, required this.page, required this.lastPage});
}

class SparepartModel {
  late String id;
  late String name;
  late String slug;
  late SummaryCategoryModel category;
  // late SummarySubCategoryModel subCategory;
  late String description;
  late String condition;
  late double price;
  String? thumbnailUrl;
  List<ImagesProduct> images = [];
  late UserModel seller;
  String? statusProduct;
  late int likes;

  SparepartModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    slug = jsonMap['slug'];
    likes = jsonMap['likes'] ?? 0;
    category = SummaryCategoryModel.fromJson(jsonMap['category']);
    // subCategory = SummarySubCategoryModel.fromJson(jsonMap['subcategory']);
    description = jsonMap['description'];
    condition = jsonMap['kondisi'];
    price = double.parse(jsonMap['price'].toString());
    thumbnailUrl = jsonMap['thumbnail_url'];
    for (var i = 0; i < jsonMap['image_urls'].length; i++) {
      images.add(ImagesProduct.fromJson(jsonMap['image_urls'][i]));
    }
    seller = UserModel.fromJsonWithoutToken(jsonMap['user'], '');
    statusProduct = jsonMap['status_products'];
  }
}
