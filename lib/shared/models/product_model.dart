import 'package:bandar_motor/shared/models/user_model.dart';

class ProductPaginationModel {
  List<ProductModel> data = [];
  late int page;
  late int lastPage;

  ProductPaginationModel(
      {required this.data, required this.page, required this.lastPage});
}

class ProductModel {
  late String id;
  late String name;
  late String slug;
  late String condition;
  late String year;
  late double price;
  late String desc;
  late double odometer;
  late SummaryMerkModel merk;
  late SummaryTypeModel type;
  late SummaryCategoryModel category;
  late SummarySubCategoryModel subCategory;
  late String thumbnailUrl;
  List<ImagesProduct> images = [];
  late UserModel seller;
  String? color;
  late bool isActive;
  late int likes;
  String? expiredAt;
  late String createdAt;
  late String updatedAt;
  String? statusProduct;

  ProductModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    slug = jsonMap['slug'];
    condition = jsonMap['kondisi'];
    year = jsonMap['tahun'];
    price = double.parse(jsonMap['price'].toString());
    desc = jsonMap['description'];
    odometer = jsonMap['jarak_tempuh'] == null
        ? 0
        : double.parse(jsonMap['jarak_tempuh'].toString());
    merk = SummaryMerkModel.fromJson(jsonMap['merk']);
    type = SummaryTypeModel.fromJson(jsonMap['type_model']);
    category = SummaryCategoryModel.fromJson(jsonMap['category']);
    subCategory = SummarySubCategoryModel.fromJson(jsonMap['subcategory']);
    thumbnailUrl = jsonMap['thumbnail_url'];
    for (var i = 0; i < jsonMap['image_urls'].length; i++) {
      images.add(ImagesProduct.fromJson(jsonMap['image_urls'][i]));
    }
    seller = UserModel.fromJsonWithoutToken(jsonMap['seller'], '');
    color = jsonMap['color'];
    isActive = jsonMap['status_products'] == 'active';
    likes = jsonMap['likes'];
    expiredAt = jsonMap['expired_at'];
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
    statusProduct = jsonMap['status_products'];
  }
}

class SummaryMerkModel {
  late String name;
  late String slug;

  SummaryMerkModel.fromJson(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'];
    slug = jsonMap['slug'];
  }
}

class SummaryTypeModel {
  late String name;
  late String slug;

  SummaryTypeModel.fromJson(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'];
    slug = jsonMap['slug'];
  }
}

class SummaryCategoryModel {
  late String name;
  late String slug;

  SummaryCategoryModel.fromJson(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'];
    slug = jsonMap['slug'];
  }
}

class SummarySubCategoryModel {
  late String name;
  late String slug;
  String? english;

  SummarySubCategoryModel.fromJson(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'];
    slug = jsonMap['slug'];
    english = jsonMap['english'];
  }
}

class ImagesProduct {
  late String id;
  late String url;

  ImagesProduct.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    url = jsonMap['url'];
  }
}

class ProductSubCategory {
  late String id;
  late String slug;
  late String name;
  late String englishName;
  late String iconUrl;
  late int totalProduct;

  static List<ProductSubCategory> reArrangeSubCategory(
      List<ProductSubCategory> data) {
    List<ProductSubCategory> dataFinal = data;
    ProductSubCategory? dataOthers;
    for (var i = 0; i < dataFinal.length; i++) {
      if (dataFinal[i].name.toLowerCase() == 'lain-lain') {
        dataOthers = dataFinal[i];
        dataFinal.removeAt(i);
      }
    }

    if (dataOthers != null) {
      dataFinal.add(dataOthers);
    }

    return dataFinal;
  }

  ProductSubCategory.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    slug = jsonMap['slug'];
    name = jsonMap['subcategory_name'];
    englishName = jsonMap['englis_version'] ?? name;
    iconUrl = jsonMap['icon_url'];
    totalProduct = jsonMap['total_products'];
  }
}
