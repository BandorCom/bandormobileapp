import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_form_vm.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_dropdown.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductFormIdentitySection extends StatelessWidget {
  final ProductFormVM model;
  const ProductFormIdentitySection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleWithWidget(
          title:
              '${Languages.of(context).category} ${model.selectedNameCategory ?? 'Produk'}',
          isRequired: true,
          validation: model.subcategoryValidation,
          child: BlocBuilder<ProductCubit, ProductState>(
              bloc: model.subCategoryCubit,
              builder: (context, state) {
                if (state is ProductSubCategoryLoaded) {
                  return CustomDropdown(
                    hintText:
                        '${Languages.of(context).pickCategory} ${model.selectedNameCategory ?? 'Produk'}',
                    data: model.selectedSubcategory?.name,
                    onTap: () {
                      model.onSubCategoryPick(context, state.data);
                    },
                  );
                } else if (state is ProductLoading) {
                  return SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  );
                } else {
                  return Container();
                }
              }),
        ),
        model.selectedIdCategory == ConstHelper.productId
            ? Column(
                children: [
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).merk,
                    isRequired: true,
                    validation: model.merkValidation,
                    child: BlocBuilder<FetchCubit, FetchState>(
                        bloc: model.merkCubit,
                        builder: (context, state) {
                          if (state is MerkLoaded) {
                            return CustomDropdown(
                              hintText:
                                  '${Languages.of(context).pickMerk} ${model.selectedNameCategory ?? 'Produk'}',
                              data: model.selectedMerk?.name,
                              onTap: () {
                                model.onMerkPick(context, state.data);
                              },
                            );
                          } else if (state is FetchLoading) {
                            return SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else {
                            return Container();
                          }
                        }),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).model,
                    child: BlocBuilder<FetchCubit, FetchState>(
                        bloc: model.typeCubit,
                        builder: (context, state) {
                          if (state is TypeModelLoaded) {
                            return CustomDropdown(
                              hintText:
                                  '${Languages.of(context).pickModel} ${model.selectedNameCategory ?? 'Produk'}',
                              data: model.selectedType?.name,
                              onTap: () {
                                model.onTypePick(context, state.data);
                              },
                            );
                          } else if (state is FetchLoading) {
                            return SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else {
                            return Container();
                          }
                        }),
                  ),
                ],
              )
            : Container(),
        SizedBox(
          height: margin32,
        ),
        CustomButton(
          title: Languages.of(context).next,
          onTap: () {
            model.onConfirmIdentity(context);
          },
        ),
        SizedBox(
          height: margin32,
        ),
      ],
    );
  }
}
