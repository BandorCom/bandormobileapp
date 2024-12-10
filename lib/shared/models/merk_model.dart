class MerkModel {
  late String id;
  late String slug;
  late String name;
  String? logo;
  late int totalProduct;

  static List<MerkModel> reArrangeMerk(List<MerkModel> data) {
    List<MerkModel> dataFinal = data;
    MerkModel? dataOthers;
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

  MerkModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    slug = jsonMap['slug'];
    name = jsonMap['subcategory_name'];
    logo = jsonMap['logo'];
    totalProduct = jsonMap['total_products'];
  }
}
