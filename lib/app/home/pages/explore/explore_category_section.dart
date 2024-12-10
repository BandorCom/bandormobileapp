import 'package:bandar_motor/app/home/pages/explore_vm.dart';
import 'package:bandar_motor/app/home/pages/search_result_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/languages/language_helper.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreCategorySection extends StatelessWidget {
  final ExploreVM model;
  const ExploreCategorySection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
        bloc: model.subCategoryCubit,
        builder: (context, state) {
          if (state is ProductLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (state is ProductSubCategoryLoaded) {
            return ListView(
              padding: EdgeInsets.symmetric(horizontal: margin8),
              children: List.generate(state.data.length, (index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => SearchResultPage(
                                  type: CategoryTypeEnum.bike,
                                  currentFilter: ProductFilterModel(
                                      subCategory: state.data[index].name),
                                )));
                  },
                  child: Container(
                    padding: EdgeInsets.all(margin16),
                    margin: EdgeInsets.only(bottom: margin16),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: isDarkTheme(context)
                                ? Colors.white54
                                : Colors.black54)),
                    child: Row(
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${isEnglish(context) ? state.data[index].englishName : state.data[index].name} (${state.data[index].totalProduct})',
                              style: mainBodyFont(context,
                                      type: FontBodyType.body4)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        )),
                        SizedBox(
                          width: margin16,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: isDarkTheme(context)
                              ? Colors.white30
                              : Colors.black38,
                        )
                      ],
                    ),
                  ),
                );
              }),
            );
          } else {
            return Container();
          }
        });
  }
}
