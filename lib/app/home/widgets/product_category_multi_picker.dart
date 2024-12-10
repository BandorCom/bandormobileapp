import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCategoryMultiPicker extends StatefulWidget {
  final List<String> currenData;
  const ProductCategoryMultiPicker({super.key, required this.currenData});

  @override
  State<ProductCategoryMultiPicker> createState() =>
      _ProductCategoryMultiPickerState();
}

class _ProductCategoryMultiPickerState
    extends State<ProductCategoryMultiPicker> {
  ProductCubit subCategoryCubit = ProductCubit();
  List<String> dataSelected = [];

  @override
  void initState() {
    subCategoryCubit.onLoadProductSubcategory(context);
    setState(() {
      dataSelected = widget.currenData;
    });
    super.initState();
  }

  TextEditingController searchController = TextEditingController();
  String searchValue = '';

  bool isChecked(String data) {
    return dataSelected.contains(data);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: margin16, vertical: margin24 / 2),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(1, -1), // Shadow position
                    ),
                  ],
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: isDarkTheme(context) ? Colors.black87 : Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Kategori',
                      style: mainBodyFont(context, type: FontBodyType.body3)
                          .copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87))
                ],
              )),
          Container(
            color: isDarkTheme(context) ? Colors.black87 : Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: CustomTextfield(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchValue = value;
                  });
                },
                prefixWidget: const Icon(Icons.search),
                hintText: 'Cari Kategori'),
          ),
          Expanded(
            child: BlocBuilder<ProductCubit, ProductState>(
                bloc: subCategoryCubit,
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Container(
                      color:
                          !isDarkTheme(context) ? Colors.white : Colors.black,
                      alignment: Alignment.center,
                      width: double.infinity,
                      height: double.infinity,
                      child: CircularProgressIndicator(
                        color: Theme.of(context).primaryColor,
                      ),
                    );
                  } else if (state is ProductSubCategoryLoaded) {
                    return Container(
                      color:
                          isDarkTheme(context) ? Colors.black87 : Colors.white,
                      child: ListView(
                        children: List.generate(state.data.length, (index) {
                          bool isShow = false;

                          if (state.data[index].name
                              .toLowerCase()
                              .contains(searchValue.toLowerCase())) {
                            isShow = true;
                          }

                          return !isShow
                              ? Container()
                              : GestureDetector(
                                  onTap: () {
                                    if (isChecked(state.data[index].name)) {
                                      setState(() {
                                        dataSelected
                                            .remove(state.data[index].name);
                                      });
                                    } else {
                                      setState(() {
                                        dataSelected
                                            .add(state.data[index].name);
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 16),
                                    decoration: BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: isDarkTheme(context)
                                                    ? Colors.white12
                                                    : Colors.black12))),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 25,
                                          height: 25,
                                          child: Checkbox(
                                              activeColor: Theme.of(context)
                                                  .primaryColor,
                                              value: isChecked(
                                                  state.data[index].name),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(4)),
                                              onChanged: (value) {
                                                if (isChecked(
                                                    state.data[index].name)) {
                                                  setState(() {
                                                    dataSelected.remove(
                                                        state.data[index].name);
                                                  });
                                                } else {
                                                  setState(() {
                                                    dataSelected.add(
                                                        state.data[index].name);
                                                  });
                                                }
                                              }),
                                        ),
                                        SizedBox(
                                          width: margin8,
                                        ),
                                        Expanded(
                                          child: Text(
                                            state.data[index].name,
                                            style: mainBodyFont(context,
                                                    type: FontBodyType.body3)
                                                .copyWith(fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                        }),
                      ),
                    );
                  } else {
                    return Container();
                  }
                }),
          ),
          Container(
            padding:
                EdgeInsets.symmetric(horizontal: margin24, vertical: margin16),
            decoration: BoxDecoration(
                color: isDarkTheme(context) ? Colors.black : Colors.white,
                border: Border(
                    top: BorderSide(
                        color: isDarkTheme(context)
                            ? Colors.white12
                            : Colors.black12))),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          dataSelected = [];
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.orange),
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: margin16,
                  ),
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        Navigator.pop(context, dataSelected);
                      },
                      title: 'Simpan (${dataSelected.length})',
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
