import 'package:bandar_motor/app/home/pages/explore/explore_page.dart';
import 'package:bandar_motor/app/home/pages/search_result_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/widgets/product_card_widget.dart';
import 'package:bandar_motor/app/home/widgets/product_carousel_widget.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scroll_indicator/scroll_indicator.dart';

class BerandaProductSection extends StatelessWidget {
  final BerandaVM model;
  const BerandaProductSection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return PaginationWidgetListview(
      isLoading: false,
      bottomMargin: 120,
      onRefresh: () {
        model.onLoadProductData(context);
      },
      onEndPage: () {},
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            BlocBuilder<ProductCubit, ProductState>(
                bloc: model.productCubit,
                builder: (context, state) {
                  if (state is ProductListLoaded) {
                    if (state.data.data.isEmpty) {
                      return Container();
                    }
                    return CarouselSlider(
                        items: List.generate(state.data.data.length, (index) {
                          return ProductCarouselWidget(
                            data: state.data.data[index],
                          );
                        }),
                        options: CarouselOptions(
                            enableInfiniteScroll: true,
                            onPageChanged: (value, _) {},
                            autoPlay: true,
                            autoPlayInterval: const Duration(seconds: 10),
                            height: 150,
                            viewportFraction: 0.90));
                  } else if (state is ProductLoading) {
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
              height: margin16,
            ),
            Row(
              children: [
                SizedBox(
                  width: margin16,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const ExplorePage()));
                  },
                  child: Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: const LinearGradient(
                            colors: [
                              Color(0xff004643),
                              Color(0xff0C1618),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.explore,
                          color: Colors.white,
                        ),
                        Text(
                          Languages.of(context).explore,
                          style: mainBody6.copyWith(color: Colors.white),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: margin8,
                ),
                Expanded(
                    child: BlocBuilder<ProductCubit, ProductState>(
                        bloc: model.categoryCubit,
                        builder: (context, state) {
                          if (state is ProductSubCategoryLoaded) {
                            return SingleChildScrollView(
                              controller: model.scrollController,
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children:
                                    List.generate(state.data.length, (index) {
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) => SearchResultPage(
                                                    type: CategoryTypeEnum.bike,
                                                    currentFilter:
                                                        ProductFilterModel(
                                                            subCategory: state
                                                                .data[index]
                                                                .name),
                                                  )));
                                    },
                                    child: Container(
                                      height: 55,
                                      margin: EdgeInsets.only(
                                          right: index == state.data.length - 1
                                              ? margin16
                                              : 0,
                                          left: index == 0 ? 0 : margin8),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 32,
                                            height: 32,
                                            child: ImageIcon(
                                              NetworkImage(
                                                  '$baseUrlStorage/${state.data[index].iconUrl}'),
                                              color: isDarkTheme(context)
                                                  ? Colors.white
                                                  : Colors.black87,
                                            ),
                                          ),
                                          Text(
                                            model.selectedLanguage == 'id'
                                                ? state.data[index].name
                                                : state.data[index].englishName,
                                            style: mainBody5.copyWith(
                                                fontSize: 12,
                                                color: Theme.of(context)
                                                    .primaryColor),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            );
                          } else if (state is ProductLoading) {
                            return Container(
                              alignment: Alignment.centerLeft,
                              child: SizedBox(
                                width: 35,
                                height: 35,
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            );
                          } else {
                            return Container();
                          }
                        }))
              ],
            ),
            SizedBox(
              height: margin8,
            ),
            Center(
              child: ScrollIndicator(
                scrollController: model.scrollController,
                width: 80,
                height: 6,
                indicatorWidth: 30,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300]),
                indicatorDecoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(
              height: margin16,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: margin24),
              width: double.infinity,
              child: BlocBuilder<ProductCubit, ProductState>(
                  bloc: model.productCubit,
                  builder: (context, state) {
                    if (state is ProductLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    } else if (state is ProductListLoaded) {
                      if (state.data.data.isEmpty) {
                        return const NoDataWidget();
                      }

                      return Wrap(
                        runSpacing: margin16,
                        alignment: WrapAlignment.spaceBetween,
                        children:
                            List.generate(state.data.data.length, (index) {
                          return FractionallySizedBox(
                              widthFactor: 0.48,
                              child: ProductCardWidget(
                                data: state.data.data[index],
                              ));
                        }),
                      );
                    } else {
                      return FailedDataWidget(onRetry: () {});
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
