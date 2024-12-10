class AddressSearchModel {
  String? postCode;
  String? address;
  late double latitude;
  late double longitude;

  AddressSearchModel.fromJson(Map<String, dynamic> jsonMap) {
    postCode = jsonMap['postcode'];
    address = jsonMap['formatted'];
    latitude = jsonMap['lat'];
    longitude = jsonMap['lon'];
  }
}

class AddressModel {
  late String id;
  late String biteshipLocationId;
  late String name;
  late String contactName;
  late String contactPhone;
  late String address;
  late String note;
  late String postalCode;
  late String latitude;
  late String longitude;
  late bool isOrigin;
  late String label;

  AddressModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    biteshipLocationId = jsonMap['biteship_location_id'];
    name = jsonMap['name'];
    contactName = jsonMap['contact_name'];
    contactPhone = jsonMap['contact_phone'];
    address = jsonMap['address'];
    note = jsonMap['note'];
    postalCode = jsonMap['postal_code'].toString();
    try {
      latitude = jsonMap['coordinate']['latitude'].toString();
      longitude = jsonMap['coordinate']['longitude'].toString();
    } catch (e) {
      latitude = '';
      longitude = '';
    }

    isOrigin = jsonMap['type'] == 'origin';
    label = jsonMap['label'];
  }
}

class AddressOsmModel {
  late String displayName;
  late String country;
  late String city;
  late String village;
  late String postalCode;
  late String state;
  late String latitude;
  late String longitude;

  Map<String, dynamic> toJson() => {
        "latitude": double.parse(latitude),
        "longitude": double.parse(longitude),
        "city": city,
        "kabupaten": village,
        "postcode": postalCode,
        "negara": country,
        "pulau": state,
        "kelurahan": '',
        "displayname": displayName
      };

  AddressOsmModel.fromJson(Map<String, dynamic> jsonMap) {
    latitude = jsonMap['lat'];
    longitude = jsonMap['lon'];
    displayName = jsonMap['display_name'];
    country = jsonMap['address']['country'] ?? '';
    city = jsonMap['address']['county'] ?? '';
    village = jsonMap['address']['village'] ?? '';
    postalCode = jsonMap['address']['postcode'] ?? '';
    state = jsonMap['address']['state'] ?? '';
  }
}
