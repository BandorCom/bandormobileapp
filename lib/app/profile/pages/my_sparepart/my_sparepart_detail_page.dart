import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/product/widgets/product_data_detail_widget.dart';
import 'package:bandar_motor/app/profile/pages/my_sparepart/my_sparepart_form_page.dart';
import 'package:bandar_motor/app/profile/viewmodel/my_sparepart_detail_vm.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class MySparepartDetailPage extends StatelessWidget {
  final String slug;
  final CategoryTypeEnum category;
  const MySparepartDetailPage(
      {super.key, required this.slug, required this.category});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MySparepartDetailVM>.reactive(viewModelBuilder: () {
      return MySparepartDetailVM();
    }, onViewModelReady: (model) {
      model.sparepartCubit.onLoadDetailSparepart(context, id: slug);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
              body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
            Expanded(
                child: ListView(
              padding: EdgeInsets.symmetric(horizontal: margin16),
              children: [
                Container(
                  margin: EdgeInsets.only(
                      top: margin24 + MediaQuery.of(context).padding.top,
                      bottom: margin16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                        height: margin16,
                      ),
                      Text(
                        category == CategoryTypeEnum.sparepart
                            ? 'Detail Suku Cadang'
                            : 'Detail Apparel',
                        style: mainBodyFont(context, type: FontBodyType.body1)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: margin16),
                BlocBuilder<SparepartCubit, SparepartState>(
                    bloc: model.sparepartCubit,
                    builder: (context, state) {
                      if (state is SparepartDetailLoaded) {
                        SparepartModel data = state.data;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                            "$baseUrlStorage/${data.thumbnailUrl}"))),
                              ),
                            ),
                            SizedBox(
                              height: margin32,
                            ),
                            Text(
                              'Foto',
                              style: mainBody3.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: margin16,
                            ),
                            Wrap(
                              spacing: margin24 / 2,
                              runSpacing: margin24 / 2,
                              children: [
                                for (var i in data.images)
                                  FractionallySizedBox(
                                    widthFactor: 0.30,
                                    child: AspectRatio(
                                      aspectRatio: 1,
                                      child: Stack(
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
                                              width: double.infinity,
                                              height: double.infinity,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  image: DecorationImage(
                                                      image:
                                                          NetworkImage(i.url),
                                                      fit: BoxFit.cover)),
                                            ),
                                          ),
                                          Positioned(
                                            top: margin4,
                                            right: margin4,
                                            child: data.images.length == 1
                                                ? Container()
                                                : GestureDetector(
                                                    onTap: () {
                                                      model.onDeleteImage(
                                                          context,
                                                          id: i.id);
                                                    },
                                                    child: Container(
                                                      width: 20,
                                                      height: 20,
                                                      decoration:
                                                          const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Colors
                                                                  .black54),
                                                      alignment:
                                                          Alignment.center,
                                                      child: const Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                        size: 14,
                                                      ),
                                                    ),
                                                  ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                data.images.length < 10
                                    ? FractionallySizedBox(
                                        widthFactor: 0.30,
                                        child: AspectRatio(
                                          aspectRatio: 1,
                                          child: GestureDetector(
                                            onTap: () {
                                              model.onAddProductImage(context,
                                                  id: data.slug);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: double.infinity,
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                      color: Theme.of(context)
                                                          .primaryColor)),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.camera_alt_rounded,
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                  ),
                                                  SizedBox(
                                                    height: margin4,
                                                  ),
                                                  Text(
                                                    'Tambah Foto',
                                                    style: mainBody5.copyWith(
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    : Container()
                              ],
                            ),
                            SizedBox(
                              height: margin24,
                            ),
                            Text(
                              category == CategoryTypeEnum.sparepart
                                  ? 'Informasi Suku Cadang'
                                  : 'Informasi Apparel',
                              style: mainBody3.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: margin16,
                            ),
                            ProductDataDetailWidget(
                              title: Languages.of(context).name,
                              data: data.name,
                            ),
                            ProductDataDetailWidget(
                              title: 'Deskripsi',
                              data: data.description,
                            ),
                            ProductDataDetailWidget(
                              title: Languages.of(context).condition,
                              data: data.condition.toUpperCase(),
                            ),
                            ProductDataDetailWidget(
                              title: Languages.of(context).price,
                              data: moneyChanger(data.price),
                            ),
                            SizedBox(
                              height: margin32,
                            ),
                            CustomButton(
                              title: 'Update Informasi',
                              onTap: () async {
                                bool? result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => MySparepartFormPage(
                                              data: data,
                                              type: category,
                                            )));

                                if (result != null && context.mounted) {
                                  model.sparepartCubit
                                      .onLoadDetailSparepart(context, id: slug);
                                }
                              },
                            ),
                            SizedBox(
                              height: margin16,
                            ),
                            GestureDetector(
                              onTap: () {
                                model.onDeleteProduct(context, id: slug);
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(
                                    vertical: margin24 / 2),
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.red),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.transparent),
                                child: Text(
                                  'Hapus Produk',
                                  style: mainBody4.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else if (state is SparepartLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    }),
                SizedBox(
                  height: margin32,
                )
              ],
            ))
          ])));
    });
  }
}
