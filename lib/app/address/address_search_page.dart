import 'package:bandar_motor/app/address/viewmodel/address_search_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:stacked/stacked.dart';

class AddressSearchPage extends StatefulWidget {
  const AddressSearchPage({super.key});

  @override
  State<AddressSearchPage> createState() => _AddressSearchPageState();
}

class _AddressSearchPageState extends State<AddressSearchPage> {
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddressSearchVM>.reactive(
        viewModelBuilder: () {
          return AddressSearchVM();
        },
        onDispose: (model) {
          model.debounce?.cancel();
        },
        onViewModelReady: (model) {},
        builder: (context, model, child) {
          return StatusbarWidget(
              child: Scaffold(
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(
                      top: margin16 + MediaQuery.of(context).padding.top,
                      left: margin16,
                      bottom: margin16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87,
                        ),
                      ),
                      SizedBox(
                        width: margin8,
                      ),
                      Text(
                        'Cari Alamat',
                        style: mainBodyFont(context, type: FontBodyType.body1)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                      left: margin16, right: margin16, bottom: margin16),
                  child: CustomTextfield(
                    hintText: 'Cari..',
                    prefixWidget: const Icon(Icons.search),
                    onChanged: (value) {
                      model.onSearchChanged(context, value);
                    },
                  ),
                ),
                Expanded(
                    child: model.currentValue.isEmpty
                        ? Center(
                            child: Text(
                              'Silahkan mencari alamat',
                              style: mainBodyFont(context,
                                  type: FontBodyType.body5),
                            ),
                          )
                        : BlocBuilder<FetchCubit, FetchState>(
                            bloc: model.searchCubit,
                            builder: (context, state) {
                              if (state is AddressSearchLoaded) {
                                return ListView(
                                  padding: EdgeInsets.zero,
                                  children:
                                      List.generate(state.data.length, (index) {
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.pop(
                                            context,
                                            LatLng(state.data[index].latitude,
                                                state.data[index].longitude));
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(margin16),
                                        decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .scaffoldBackgroundColor,
                                            border: Border(
                                                bottom: BorderSide(
                                                    color: isDarkTheme(context)
                                                        ? Colors.white10
                                                        : Colors.black12))),
                                        child: Text(
                                          state.data[index].address ?? '',
                                          style: mainBodyFont(context),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              } else if (state is FetchLoading) {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: Theme.of(context).primaryColor,
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            })),
              ],
            ),
          ));
        });
  }
}
