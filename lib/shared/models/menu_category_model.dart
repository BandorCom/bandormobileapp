class MenuCategory {
  late String id;
  late String slug;
  late String name;
  String? iconUrl;
  late String createdAt;
  late String updatedAt;

  MenuCategory.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    slug = jsonMap['slug'];
    name = jsonMap['name'];
    iconUrl = jsonMap['icon_url'];
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
  }
}
