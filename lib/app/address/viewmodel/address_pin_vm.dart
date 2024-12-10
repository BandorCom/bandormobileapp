import 'package:bandar_motor/app/address/address_search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:stacked/stacked.dart';

class AddressPinVM extends BaseViewModel {
  LatLng? selectedCoordinate;

  MapController? mapController;

  onMoveCamera(LatLng data) {
    mapController?.move(data, 17);
    selectedCoordinate = data;
    notifyListeners();
  }

  onSearchAddress(BuildContext context) async {
    LatLng? result = await Navigator.push(
        context, MaterialPageRoute(builder: (_) => const AddressSearchPage()));

    if (result != null) {
      onMoveCamera(result);
    }
  }

  onInit({LatLng? currentLocation}) {
    mapController = MapController();
    if (currentLocation == null) {
      Geolocator.getCurrentPosition().then((value) {
        onMoveCamera(LatLng(value.latitude, value.longitude));
      });
    } else {
      Future.delayed(const Duration(seconds: 0), () {
        onMoveCamera(currentLocation);
      });
    }
  }
}
