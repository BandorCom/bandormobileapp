class TypeModel {
  late String id;
  late String merkId;
  String? subCategoryId;
  late String slug;
  late String name;

  TypeModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    merkId = jsonMap['merk_id'];
    subCategoryId = jsonMap['sub_category_id'];
    slug = jsonMap['slug'];
    name = jsonMap['name'];
  }
}
