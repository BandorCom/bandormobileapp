import 'package:bandar_motor/app/address/address_form_page.dart';
import 'package:bandar_motor/app/address/viewmodel/address_list_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class AddressListPage extends StatelessWidget {
  final int preloadIndex;
  final bool isPicker;
  const AddressListPage(
      {super.key, this.preloadIndex = 0, this.isPicker = false});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddressListVM>.reactive(viewModelBuilder: () {
      return AddressListVM();
    }, onViewModelReady: (model) {
      model.onChangeSelectedIndex(preloadIndex);
      model.onLoadDataUser(context);
      BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: margin16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: margin24 + MediaQuery.of(context).padding.top,
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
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
                  ),
                  SizedBox(
                    height: margin8,
                  ),
                  Text(
                    'Alamat Saya',
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            !model.isSeller
                ? SizedBox(
                    height: margin16,
                  )
                : Container(
                    margin: EdgeInsets.only(
                        top: margin8, left: margin16, bottom: margin16),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(model.getCategoryTitle.length,
                            (index) {
                          return GestureDetector(
                            onTap: () {
                              model.onChangeSelectedIndex(index);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: margin8, horizontal: margin16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: model.selectedIndex == index
                                      ? Theme.of(context).primaryColor
                                      : Colors.transparent),
                              child: Text(
                                model.getCategoryTitle[index],
                                style: mainBody4.copyWith(
                                    color: model.selectedIndex == index
                                        ? Colors.white
                                        : isDarkTheme(context)
                                            ? Colors.white54
                                            : Colors.black54,
                                    fontWeight: model.selectedIndex == index
                                        ? FontWeight.bold
                                        : FontWeight.normal),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
            Expanded(
              child: BlocBuilder<AddressCubit, FetchState>(
                  bloc: BlocProvider.of<AddressCubit>(context),
                  builder: (context, state) {
                    if (state is FetchLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    } else if (state is AddressListLoaded) {
                      if (model.getListAddressData(state).isEmpty) {
                        return SizedBox(
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const NoDataWidget(),
                              Container(
                                margin: EdgeInsets.only(
                                    top: margin16,
                                    left: margin16,
                                    right: margin16),
                                child: CustomButton(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => AddressFormPage(
                                                  isOrigin:
                                                      model.selectedIndex == 1,
                                                )));
                                  },
                                  title: '+ Tambah Alamat',
                                ),
                              )
                            ],
                          ),
                        );
                      }

                      return ListView(
                        padding: EdgeInsets.symmetric(horizontal: margin16),
                        children: [
                          Column(
                            children: List.generate(
                                model.getListAddressData(state).length,
                                (index) {
                              AddressModel data =
                                  model.getListAddressData(state)[index];

                              return GestureDetector(
                                onTap: () {
                                  if (isPicker) {
                                    Navigator.pop(context, data);
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.only(bottom: margin16),
                                  padding: EdgeInsets.all(margin16),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: isDarkTheme(context)
                                              ? Colors.white24
                                              : Colors.black26)),
                                  width: double.infinity,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data.label,
                                        style: mainBodyFont(context).copyWith(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        height: margin4,
                                      ),
                                      Text(
                                        data.name,
                                        style: mainBodyFont(context),
                                      ),
                                      SizedBox(
                                        height: margin4,
                                      ),
                                      Text(
                                        model.getParsingAddress(data.address),
                                        style: mainBodyFont(context,
                                            type: FontBodyType.body5,
                                            textOpacity: 0.54),
                                      ),
                                      model.selectedIndex == 1
                                          ? GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (_) =>
                                                            AddressFormPage(
                                                              data: data,
                                                              isOrigin: true,
                                                            )));
                                              },
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                    top: margin16),
                                                width: double.infinity,
                                                padding: EdgeInsets.symmetric(
                                                    vertical: margin24 / 2),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Colors.orange),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  'Edit Alamat',
                                                  style: mainBody5.copyWith(
                                                      color: Colors.white),
                                                ),
                                              ),
                                            )
                                          : isPicker
                                              ? Container()
                                              : Container(
                                                  margin: EdgeInsets.only(
                                                      top: margin16),
                                                  child: IntrinsicHeight(
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                            child:
                                                                GestureDetector(
                                                          onTap: () {
                                                            Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                    builder: (_) =>
                                                                        AddressFormPage(
                                                                          isOrigin:
                                                                              false,
                                                                          data:
                                                                              data,
                                                                        )));
                                                          },
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    vertical:
                                                                        margin24 /
                                                                            2),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color: Colors
                                                                    .orange),
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                              'Edit Alamat',
                                                              style: mainBody5
                                                                  .copyWith(
                                                                      color: Colors
                                                                          .white),
                                                            ),
                                                          ),
                                                        )),
                                                        SizedBox(
                                                          width: margin24 / 2,
                                                        ),
                                                        AspectRatio(
                                                          aspectRatio: 1,
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              model
                                                                  .onDeleteAddress(
                                                                      context,
                                                                      data.id);
                                                            },
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10),
                                                                  color: Colors
                                                                      .red),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: const Icon(
                                                                Icons.delete,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                )
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                          model.selectedIndex == 1
                              ? Container()
                              : Container(
                                  margin: EdgeInsets.only(top: margin16),
                                  child: CustomButton(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  const AddressFormPage(
                                                    isOrigin: false,
                                                  )));
                                    },
                                    title: '+ Tambah Alamat',
                                  ),
                                ),
                          SizedBox(
                            height: margin32,
                          )
                        ],
                      );
                    } else {
                      return FailedDataWidget(onRetry: () {
                        BlocProvider.of<AddressCubit>(context)
                            .onLoadDataAddress(context);
                      });
                    }
                  }),
            ),
          ],
        ),
      ));
    });
  }
}
