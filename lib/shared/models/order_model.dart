import 'dart:convert';

import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/models/payment_instruction_model.dart';

class OrderPaginationModel {
  late int page;
  late int finalPage;
  late int totalData;
  List<OrderModel> data = [];

  OrderPaginationModel(
      {required this.page,
      required this.totalData,
      required this.finalPage,
      required this.data});
}

class OrderModel {
  late String id;
  late String orderNumber;
  late double totalPrice;
  late double tax;
  late double subtotal;
  late double serviceFee;
  late double discount;
  late String status;
  late String? notes;
  late String createdAt;
  String? paymentMethod;
  List<OrderItem> data = [];

  PaymentInstructionModel? payment;

  OrderModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    orderNumber = jsonMap['order_number'];
    subtotal = double.parse(jsonMap['subtotal'].toString());
    totalPrice = double.parse(
        jsonMap['total'] == null ? '0' : jsonMap['total'].toString());
    tax = double.parse(jsonMap['tax'].toString());
    serviceFee = double.parse(jsonMap['service_fee'].toString());
    discount = double.parse(jsonMap['discount'].toString());
    status = jsonMap['status'];
    notes = jsonMap['notes'];
    createdAt = jsonMap['created_at'];
    paymentMethod = jsonMap['payment_method'];

    data = List.generate(jsonMap['items'].length, (index) {
      return OrderItem.fromJson(jsonMap['items'][index]);
    });

    payment = jsonMap['payment'] == null
        ? null
        : PaymentInstructionModel.fromJson(jsonMap['payment']);
  }
}

class OrderItem {
  late String id;
  late String name;
  late String description;
  late double price;
  late int qty;
  late double weight;
  late String condition;
  AddressModel? shippingAddress;
  AddressModel? destinationAddress;
  TrackingModel? tracking;

  OrderItem.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['product']['name'];
    description = jsonMap['product']['description'];
    price = double.parse(jsonMap['product']['price'].toString());
    condition = jsonMap['product']['kondisi'];
    qty = int.parse(jsonMap['qty'].toString());
    // weight = double.parse(jsonMap['weight'].toString());
    if (jsonMap['origin_address'] != null) {
      shippingAddress = AddressModel.fromJson(jsonMap['origin_address']);
    }

    if (jsonMap['destination_address'] != null) {
      destinationAddress =
          AddressModel.fromJson(jsonMap['destination_address']);
    }

    try {
      tracking = TrackingModel.fromJson(jsonMap['shipping']);
    } catch (e) {
      tracking = null;
    }
  }
}

class TrackingModel {
  late String id;
  late Map<String, dynamic> trackingData;
  late double ongkir;
  late List<dynamic> history;
  late String trackignId;

  TrackingModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    trackingData = json.decode(jsonMap['courier']);
    ongkir = double.parse(jsonMap['ongkir'].toString());
    history = json.decode(jsonMap['history']);
    trackignId = jsonMap['tracking_id'];
  }
}
