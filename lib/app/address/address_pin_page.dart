import 'package:bandar_motor/app/address/viewmodel/address_pin_vm.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:stacked/stacked.dart';

class AddressPinPage extends StatelessWidget {
  final LatLng? currentLocation;
  const AddressPinPage({super.key, this.currentLocation});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddressPinVM>.reactive(viewModelBuilder: () {
      return AddressPinVM();
    }, onViewModelReady: (model) {
      model.onInit(currentLocation: currentLocation);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: FlutterMap(
                  mapController: model.mapController,
                  options: MapOptions(
                    onMapEvent: (event) {
                      model.onMoveCamera(event.camera.center);
                    },
                    initialCenter:
                        const LatLng(-6.175403044435683, 106.82713130916693),
                    initialZoom: 17,
                  ),
                  children: model.selectedCoordinate == null
                      ? [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                'dev.fleaflet.flutter_map.example',
                          ),
                        ]
                      : [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                'dev.fleaflet.flutter_map.example',
                          ),
                          MarkerLayer(markers: [
                            Marker(
                                point: model.selectedCoordinate!,
                                child: Icon(
                                  Icons.location_on,
                                  size: 40,
                                  color: Theme.of(context).primaryColor,
                                ))
                          ])
                        ]),
            ),
            Positioned(
              top: margin16 + MediaQuery.of(context).padding.top,
              left: margin16,
              right: margin16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Colors.white),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: margin16,
                  ),
                  GestureDetector(
                    onTap: () {
                      model.onSearchAddress(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(margin16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: Colors.black54,
                          ),
                          SizedBox(
                            width: margin16,
                          ),
                          Expanded(
                              child: Text(
                            'Cari Alamat...',
                            style: mainBody4.copyWith(color: Colors.black87),
                          ))
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Positioned(
              bottom: margin16,
              left: margin16,
              right: margin16,
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        model.onInit();
                      },
                      child: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).primaryColor),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.my_location,
                            color: Colors.white,
                          )),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (model.selectedCoordinate == null) {
                        showSnackbar(context,
                            title: 'Pilih Lokasi',
                            message: 'Mohon menunggu hingga pin point muncul',
                            customColor: Colors.orange);
                      } else {
                        Navigator.pop(context, model.selectedCoordinate);
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                        vertical: margin16,
                      ),
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: margin16,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Theme.of(context).primaryColor),
                      child: Text(
                        'Pilih Lokasi',
                        style: mainBody3.copyWith(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ));
    });
  }
}
