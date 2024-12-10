class CourierGroupingModel {
  String courierName;
  List<CourierModel> data = [];

  CourierGroupingModel({required this.courierName, required this.data});

  static List<CourierGroupingModel> groupingDataCourier(
      List<CourierModel> data) {
    List<CourierGroupingModel> dataFinal = [];

    for (var i = 0; i < data.length; i++) {
      int? foundIndex;
      for (var j = 0; j < dataFinal.length; j++) {
        if (dataFinal[j].courierName == data[i].courierName) {
          foundIndex = j;
        }
      }

      if (foundIndex == null) {
        dataFinal.add(CourierGroupingModel(
            courierName: data[i].courierName, data: [data[i]]));
      } else {
        dataFinal[foundIndex].data.add(data[i]);
      }
    }

    return dataFinal;
  }
}

class CourierModel {
  late String company;
  late String courierName;
  late String courierCode;
  late String serviceName;
  late String serviceCode;
  late String description;
  late String shipmentDuration;
  late String shipmentDurationUnit;
  late String serviceType;
  late String shippingType;
  late double price;
  late String type;

  CourierModel.fromJson(Map<String, dynamic> jsonMap) {
    company = jsonMap['company'];
    courierName = jsonMap['courier_name'];
    courierCode = jsonMap['courier_code'];
    serviceName = jsonMap['courier_service_name'];
    serviceCode = jsonMap['courier_service_code'];
    description = jsonMap['description'];
    shipmentDuration = jsonMap['shipment_duration_range'];
    shipmentDurationUnit = jsonMap['shipment_duration_unit'];
    serviceType = jsonMap['service_type'];
    shippingType = jsonMap['shipping_type'];
    price = double.parse(jsonMap['price'].toString());
    type = jsonMap['type'];
  }
}
