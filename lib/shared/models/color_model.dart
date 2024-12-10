class ColorModel {
  late String id;
  late String name;
  late String colorCode;
  late int totalProduct;

  ColorModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    colorCode = jsonMap['color_code'];
    totalProduct = jsonMap['total_products'];
  }
}
