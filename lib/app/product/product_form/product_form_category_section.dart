import 'package:bandar_motor/app/product/product_form_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/category_helper.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductFormCategorySection extends StatelessWidget {
  final ProductFormVM model;
  const ProductFormCategorySection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchCubit, FetchState>(
        bloc: model.categoryCubit,
        builder: (context, state) {
          if (state is FetchLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (state is MenuCategoryLoaded) {
            return Column(
              children: [
                Column(
                  children: List.generate(state.data.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        model.onChangeIdCategory(
                            state.data[index].id, state.data[index].name);
                      },
                      child: Container(
                        padding: EdgeInsets.all(margin16),
                        margin: EdgeInsets.only(bottom: margin16),
                        decoration: BoxDecoration(
                            color:
                                model.selectedIdCategory == state.data[index].id
                                    ? Theme.of(context).primaryColor
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: Theme.of(context).primaryColor)),
                        child: Row(
                          children: [
                            // const SizedBox(
                            //   width: 24,
                            //   height: 24,
                            // ),
                            // state.data[index].iconUrl == null
                            //     ? const SizedBox(
                            //         width: 24,
                            //         height: 24,
                            //       )
                            //     : SizedBox(
                            //         width: 24,
                            //         height: 24,
                            //         child: Image.network(
                            //             '$baseUrlStorage/${state.data[index].iconUrl}'),
                            //       ),
                            // SizedBox(
                            //   width: margin16,
                            // ),
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  getCategoryLocalization(
                                      context, state.data[index].id),
                                  style: model.selectedIdCategory ==
                                          state.data[index].id
                                      ? mainBody4.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white)
                                      : mainBodyFont(context,
                                              type: FontBodyType.body4)
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: margin4,
                                ),
                                RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: Languages.of(context).add,
                                      style: model.selectedIdCategory ==
                                              state.data[index].id
                                          ? mainBody5.copyWith(
                                              color: Colors.white54)
                                          : mainBodyFont(context,
                                              type: FontBodyType.body5,
                                              textOpacity: 0.54)),
                                  TextSpan(
                                      text:
                                          '${getCategoryLocalization(context, state.data[index].id)} ',
                                      style: model.selectedIdCategory ==
                                              state.data[index].id
                                          ? mainBody5.copyWith(
                                              fontWeight: FontWeight.bold)
                                          : mainBodyFont(
                                              context,
                                              type: FontBodyType.body5,
                                            ).copyWith(
                                              fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text: Languages.of(context)
                                          .toyourProductList,
                                      style: model.selectedIdCategory ==
                                              state.data[index].id
                                          ? mainBody5.copyWith(
                                              color: Colors.white54)
                                          : mainBodyFont(context,
                                              type: FontBodyType.body5,
                                              textOpacity: 0.54)),
                                ]))
                              ],
                            )),
                            // SizedBox(
                            //   width: margin16,
                            // ),
                            // Icon(
                            //   Icons.arrow_forward_ios,
                            //   size: 16,
                            //   color: model.selectedIdCategory ==
                            //           state.data[index].id
                            //       ? Colors.white38
                            //       : isDarkTheme(context)
                            //           ? Colors.white30
                            //           : Colors.black38,
                            // )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(
                  height: margin32,
                ),
                CustomButton(
                  onTap: () {
                    model.onConfirmCategory(context);
                  },
                  title: Languages.of(context).next,
                ),
                SizedBox(
                  height: margin32,
                )
              ],
            );
          } else {
            return Container();
          }
        });
  }
}
